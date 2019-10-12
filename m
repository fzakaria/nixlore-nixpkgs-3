From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Gnome 3.34.1 staging
Date: Sat, 12 Oct 2019 10:02:06 +0000
Message-ID: <71022.c541309339@nixpkgs.nixlore.dev>
In-Reply-To: <71022@nixpkgs.nixlore.dev>
References: <71022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71022#issuecomment-541309339
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs (made with https://github.com/jtojnar/what-changed/):
```
8ded001947fe993654a511b9ded070b6a5a9edb3: gdk-pixbuf: 2.38.2 -> 2.46.0
2.40.0 (stable)
===

  - Allow creating a GdkPixbuf instance without any property [Federico Mena
    Quintero, #91]
	
	
c7b15aa3fb85defa487772fb2e2013ffd1611bf8: libsoup: 2.68.1 -> 2.68.2
Changes in libsoup from 2.68.1 to 2.68.2:

        * Documentation fixes [Sonny Piers]

        * Windows compatibility test fixes [Ignacio Casal Quinteiro]

        * WebSockets: client_max_window_bits in server must have a value [Carlos Garcia Campos]
        * build: improve diagnostics when detecting Apache [Simon McVittie]

        * NTLM: Make v2 authentication more robust [Claudio Saavedra]

        * Updated translations: British English, Chinese (Taiwan), Danish, Dutch
	
	
05d393e7594f1a0c891f5858f354bb3610aca51e: librsvg: 2.46.0 → 2.46.1
Version 2.46.1
- #506 - Fix empty patterns which reference a fallback pattern with
  children.
	
	
8159245cb89bcf6c6c7408ed59aab4c3abaee72d: gtk3: 3.24.11 → 3.24.12
Overview of Changes in GTK+ 3.24.12
===================================

* file chooser: allow sorting by file type

* dnd: fix pointer offsets under X11 and Wayland

* broadway: Fix a font problem

* mir Drop this backend

* printing: Get PPD from original host if needed

* a11y: Fix interference with clutter a11y impl

* Translation updates:
  Brazilian Portuguese
  Czech
  Danish
  Dutch
  Italian
  Greek
  Lithuanian
  Norwegian BokmÃ¥l
  Polish
  Romanian
  Slovenian
  Spanish
  Turkish
	
	
	
f0b89403c475a5355e1a833561d96cc2ac1e3d6f: glib-networking: 2.62.0 → 2.62.1
2.62.1 - October 4, 2019
========================

- Fix two memory leaks (!71, !72, Claudio Saavedra)
	
	
02b966ab9271999b0333f60f7095aebffa813b0e: glib: 2.62.0 → 2.62.1
Overview of changes in GLib 2.62.1
==================================

* Fix regression in g_file_copy() when passing
  `G_FILE_COPY_TARGET_DEFAULT_PERMS` flag; the destination permissions would be
  private rather than following the process’ umask (!1142)

* Several `GDateTime` parsing fixes (!1127)

* Always build the tests if installed-tests are enabled, so that the tests can
  actually be installed (!1141)

* Bugs fixed:
  - #174 g_file_copy always preserves  permissions, even if G_FILE_COPY_ALL_METADATA flag is not set
  - #1865 g_variant_get_data_as_bytes fails after serializing a variant
  - #1875 Segfault and Overflow in __gio_xdg_cache_mime_type_subclass() with Wps-Office installed
  - #1887 glib 2.62.0 breaks loading dylibs as modules
  - #1888 2.62: docs build on Windows broken
  - !1021 docs: Remove priv pointers from the tutorial example
  - !1094 Backport to 2.62: gmodule: use dl implementation on macOS
  - !1101 Backport !1092 “Fix doc build on Windows” to glib-2-62
  - !1102 Backport !1080 “tests: Fix skipping mkdir-with-parents-permission test” to glib-2-62
  - !1103 Backport !1085 “xdgmime: Prevent infinite loops from badly-formed MIME registrations” to glib-2-62
  - !1127 Backport !1125 and !1115 GDateTime parsing fixes to glib-2-62
  - !1128 Backport !1043 “gvariant: Handle empty serialisations in get_child_value()” to glib-2-62
  - !1140 [2.62] g_file_info_get_modification_date_time: Calculate in integer domain
  - !1141 [2.62] Always build tests if we enabled installed-tests
  - !1142 Backport !1134 Fix for file copy permissions to glib-2-62

* Translation updates:
  - Danish
  - Italian
  - Panjabi
  - Serbian
  - Turkish
```
