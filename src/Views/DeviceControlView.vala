/*
 * SPDX-License-Identifier: GPL-3.0-or-later
 * SPDX-FileCopyrightText: 2024 Andrew Vojak <andrew.vojak@gmail.com>
 */

public class Cinder.DeviceControlView : Adw.Bin {

    private Cinder.TemperatureControlPage temperature_control_page;
    private Cinder.PresetsPage presets_page;

    construct {
        var carousel = new Adw.Carousel () {
            orientation = Gtk.Orientation.VERTICAL,
            allow_scroll_wheel = true,
            allow_mouse_drag = false,
            interactive = true,
            hexpand = true,
            vexpand = true
        };

        var carousel_indicator = new Adw.CarouselIndicatorDots () {
            orientation = Gtk.Orientation.VERTICAL,
            carousel = carousel
        };

        temperature_control_page = new Cinder.TemperatureControlPage ();
        temperature_control_page.target_temperature_changed.connect ((temperature) => {
            target_temperature_changed (temperature);
        });
        presets_page = new Cinder.PresetsPage ();
        presets_page.preset_selected.connect ((temperature) => {
            target_temperature_changed (temperature);
            temperature_control_page.set_target_temperature (temperature);
        });

        carousel.append (temperature_control_page);
        carousel.append (presets_page);

        var box = new Gtk.Box (Gtk.Orientation.HORIZONTAL, 8);
        box.append (carousel_indicator);
        box.append (carousel);

        child = box;
    }

    public void set_current_temperature (int temperature) {
        temperature_control_page.set_current_temperature (temperature);
    }

    public void set_target_temperature (int temperature) {
        temperature_control_page.set_target_temperature (temperature);
    }

    public void set_temperature_unit (Cinder.EmberMug.TemperatureUnit unit) {
        //  temperature_control_page.set_temperature_unit (unit);
        temperature_control_page.temperature_unit_changed ();
        presets_page.temperature_unit_changed ();
    }

    public void device_empty () {
        temperature_control_page.device_empty ();
    }

    public void device_not_empty () {
        temperature_control_page.device_not_empty ();
    }

    public signal void target_temperature_changed (int temperature);

}