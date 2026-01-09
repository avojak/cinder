/*
 * SPDX-License-Identifier: GPL-3.0-or-later
 * SPDX-FileCopyrightText: 2024 Andrew Vojak <andrew.vojak@gmail.com>
 */

public class Cinder.AddPresetDialog : Adw.Window {


    public AddPresetDialog (Gtk.Window parent) {
        Object (
            transient_for: parent,
            modal: true,
            deletable: false
        );
    }

    construct {
        var header_bar = new Adw.HeaderBar () {
            title_widget = new Adw.WindowTitle (_("Add a Temperature Preset"), "")
        };

        var cancel_button = new Gtk.Button.with_label (_("Cancel"));
        var add_button = new Gtk.Button.with_label (_("Add"));
        add_button.add_css_class ("suggested-action");

        cancel_button.clicked.connect (() => {
            close ();
        });
        add_button.clicked.connect (() => {
            // TODO
        });

        header_bar.pack_start (cancel_button);
        header_bar.pack_end (add_button);

        var title_input = new Adw.EntryRow () {
            title = _("Name"),
            text = _("Custom"),
            input_purpose = Gtk.InputPurpose.FREE_FORM,
            show_apply_button = false
        };

        var temperature_input = new Adw.EntryRow () {
            title = _("Temperature"),
            input_purpose = Gtk.InputPurpose.DIGITS,
            show_apply_button = false
        };

        var temperature_control = new Cinder.TemperatureControl (56) {
            margin_end = 0,
            margin_bottom = 0
        };

        var box = new Gtk.Box (Gtk.Orientation.VERTICAL, 16);
        box.append (title_input);
        box.append (temperature_control);

        var clamp = new Adw.Clamp () {
            orientation = Gtk.Orientation.HORIZONTAL,
            maximum_size = 200,
            child = box,
            margin_top = 16,
            margin_bottom = 16
        };

        var toolbar_view = new Adw.ToolbarView () {
            content = clamp
        };
        toolbar_view.add_top_bar (header_bar);

        content = toolbar_view;

        var escape_key_controller = new Gtk.EventControllerKey ();
        escape_key_controller.key_pressed.connect ((keyval, keycode, state) => {
            if (keyval == Gdk.Key.Escape) {
                close ();
            }
        });
        toolbar_view.add_controller (escape_key_controller);
    }

}