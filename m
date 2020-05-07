From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome3.glade: 3.22.2 -> 3.36.0
Date: Thu, 07 May 2020 18:39:55 +0000
Message-ID: <87202.c625428689@nixpkgs.nixlore.dev>
In-Reply-To: <87202@nixpkgs.nixlore.dev>
References: <87202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87202#issuecomment-625428689
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[news](https://gitlab.gnome.org/GNOME/glade/-/blob/1d14a4b94f9eaaa0fe0b0d45bf39a65717e9bba5/NEWS):

> 
> Glade 3.36.0
> ============
> 
> 	- widget: canonicalize support-warning property name
> 	- tests: Include back GtkTreeViewColumn
> 	- gtk+: properly cast to avoid warnings
> 	- gtk+: workaround truncation warning by being safer
> 	- gladeui: remove unused type_func variable
> 	- gladeui: Ensure that we write the "type-func" property when a get-type-function is defined in the catalog
> 	- Allow to specify placeholder to GtkListBox
> 	- gtk+: Allow to use GtkResponseType with GtkDialog and GtkInfobar buttons
> 	- gladeui: Change the boolean parsing logic to be the same as Gtk
> 	- Appdata: update app-id
> 	- Update FSF address
> 	- gladeui: Modernize GladeSignalEditor codebase
> 	- RDNN appdata & desktop file
> 	- gtk+: Add homogeneous property to GtkStackSwitcher
> 	- gladeui: Fix wrong pointer convertion in GladeDesignView
> 	- gtk+: Provide Gtk 3.22 properties for GtkScrolledWindow
> 	- gtk+: Add missing 3.22 enum/flag values
> 	- gladeui: Modernize GladeWidgetAdaptor definition
> 	- gtk+: Keep internationalization context in Atk properties
> 	- gladeui: Plug tiny leak on Drag & Drop
> 	- gladeui: Fix crash on drag-n-drop
> 	- gladeui: fix several tiny memory leaks found with valgrind
> 	- Make it easier to track GladeXML elements and be GObject Introspection friendly by registering boxed types
> 	- gladeui: Replace the last occurences of GladeWidgetClass with GladeWidgetAdaptor in the comments
> 	- gladeui: Use G_DECLARE_FINAL_TYPE for GladeObjectStub
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeNamedIconChooserDialog
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeInspector
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeEditorProperty
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeEditor
> 	- gladeui: Use G_DECLARE_INTERFACE for GladeEditable
> 	- gladeui: Use G_DECLARE_INTERFACE for GladeDrag
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeDesignView
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeDesignLayout
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeCommand
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeClipboard
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeCellRendererIcon
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeBaseEditor
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeApp
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeAdaptorChooserWidget
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeEditorSkeleton
> 	- gladeui: Use G_DECLARE_DERIVABLE_TYPE for GladeEditorTable
> 	- dnd: Enable Drag&Drop on wayland
> 	- gladeui: remove implicit cast in assignment
> 	- build: remove G_CONST_RETURN usage
> 	- gladeui: ignore various GParameter deprecations
> 	- Fix on debug traces after rename GladePropertyClass to GladePropertyDef
> 	- meson: Activate enable-debug variables
> 	- Prevent dragging an ancestor inside a child
> 	- GladePopup: Clear add item when adding as toplevel
> 	- GtkImage: Fix icon size being reset
> 	- build: Fix OSX support in meson
> 	- build: Do not use a system variable only for Windows
> 	- Fix loading dylibs on OSX
> 	- Set the "About Dialogue" as modal
> 	- Fix split sentense in GladeProject
> 	- Adding "Glade" to "About" section.
> 	- Respect the Glade namespace for macros and defines
> 	- Rename *Klass to *Class as there are no name collision anymore
> 	- Fix two memory leaks discovered with valgrind
> 	- GladeSignalDef: fix documentation for glade_signal_def_set_deprecated
> 	- Rename GWActionClass to GladeWidgetActionDef to use the right namespace
> 	- Rename GladePropertyClass to GladePropertyDef and declare it as boxed
> 	- Rename GladeSignalClass to GladeSignalDef and declare it as boxed
> 	- Create GladeSettings to hold the settings instead of using a Gtk widget for holding it
> 	- Add GDK_VERSION_MIN_REQUIRED
> 	- Utils: get the absolute path but avoid accessing it
> 	- Fix several compiler warnings
> 	- Replace some functions by Gtk 3.22 ones
> 	- GladeSignalClass: rename glade_signal_class_get_type
> 	- Allow to use GtkFileChooserNative
> 	- GladeProperty: Keep the bind-source, bind-property and bind-flags elements
> 	- Couple of fixes for memory leaks found with valgrind
> 	- GtkLinkButton: allow to edit the label
> 	- gladeui: Fix several memory leaks with GladeWidgetAdaptor
> 	- gladeui: Fix leak of create_type in GladePropertyClass
> 	- gladeui: fix memory leak in GWActionClass
> 	- introspection: Add many annotations to sources
> 	- No wide handles in `center_paned` and `left_paned`
> 	- flatpak: Set meson as buildsystem
> 	- build: Port to meson build system
> 	- gtk+: Add deprecated flag to GtkButton and GtkImage stock properties
> 	- doc: remove missing xml files
> 	- doc: Modernize the documentation
> 	- docs: Make some changes to fix warnings with the documentation
> 	- Add metadata information about releases
> 	- i18n: Do not use input file for not translated files
> 	- Fix xgettext string extraction for catalogs
> 	- snap: update for icon filename changes
> 	- Add translator comments to the .desktop file
> 	- gladeui-2.0.pc: Data paths relative to datadir
> 	- icon: update app icon
> 	- GladeProject: escape markup in parser errors
> 	- Use autoreconf instead deprecated gnome-common
> 	- Stop defaulting missing images to deprecated stock icons
> 	- Migrate from intltool to gettext
> 	- gladeui: Fix GIR package reference and add c-include
> 	- dtd: Add several new elements
> 	- Add initial implementation of Automatic Templates
> 	- GladeIntro: fix regresion in find_widget_forall()
> 	- GladeProject: add handler signals
> 	- GladeEditor: expose signal editor widget as a property
> 	- GladeIntro: use name and buildable name to find widgets
> 	- GladeWindow: simplify pointer mode actions
> 	- GladeWindow: move actions to GtkApplication
> 	- GladeEPropAttrs: use sane adjustment values for size and scale attrs
> 	- GtkActionable: add action-target property
> 	- Fix tab/space identation
> 	- GladeWidgetAdaptor: add glade_widget_adaptor_get_display_name()
> 	- GladeWindow: port to GtkApplication
> 	- Remove GladeInstantiable prefix from UI
> 	- GladeGtkBin: add initial support for GtkBin abstract class
> 	- GladeWidget: add support for abstract classes
> 	- widget-editor: Replace margin right/left for end/start
> 	- GladeModelButton: improve editor
> 	- GladeEditorProperty, GladePropertyClass, GladeWidgetAdaptor:
> 	- GladeModelButton: enable icon/iconic properties
> 	- Gtk plugin: add support for GFileIcon
> 	- Add initial support for GFile type properties
> 	- Bump Gtk required version to 3.22
> 	- GladeGtkBox: improve children sort function
> 	- GladeGtkHeaderBar: Improve position packing property handling
> 	- Add OARS tags
> 	- Gtk catalog: mark GtkImageMenuItem as deprecated since 3.10
> 	- GladeWidgetAdaptor: added deprecated-since metadata
> 	- GladeImageItemEditor: use display name for commands names
> 	- GladeCommand: ensure widget name on object properties
> 	- GladeGtkAdjustment: add digits virtual property
> 	- GladeEPropNumeric: bind precision property to spin button
> 	- GladeProperty: add precision property
> 	- GladePropertyClass: round floating point values to epsilon
> 	- ui/widget: Make template ver# warning more useful
> 	- GladeCommand: ignore special child types placeholders in add command. GladeGtkWindow: mark titlebar placeholder as special child type.
> 	- Gtk Catalog: add back GtkStatusbar
> 	- GladeGtkHeaderBar: mark title and subtitle as translatable
> 	- GladeGtkDialog: chain up post_create() method
> 	- GladeGtkWindow: remove get_children() method
> 	- GladeAdaptorChooser: add missing translation domain
> 	- GladeGtkWidget: save accessible-role atk property
> 	- GladeGtkWindow: fix regression in csd handling
