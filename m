From: "gokul656" <gokul656@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etherape crashes on start
Date: Sun, 25 Feb 2018 13:32:52 +0000
Message-ID: <18129.c368309713@nixpkgs.nixlore.dev>
In-Reply-To: <18129@nixpkgs.nixlore.dev>
References: <18129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18129#issuecomment-368309713
X-GitHub-Login: gokul656
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i try to open ehterape it is showing like this.
please help me.
(etherape:7094): libglade-WARNING **: Could not load support for `gnome': libgnome.so: cannot open shared object file: No such file or directory

(etherape:7094): libglade-WARNING **: unknown widget class 'GnomeCanvas'

(etherape:7094): Gtk-WARNING **: gtk_scrolled_window_add(): cannot add non scrollable widget use gtk_scrolled_window_add_with_viewport() instead
EtherApe-INFO: sctp protocol not supported
EtherApe-INFO: ddp protocol not supported
EtherApe-INFO: ddp protocol not supported
EtherApe-INFO: ddp protocol not supported
EtherApe-INFO: ddp protocol not supported

(etherape:7094): GLib-GObject-WARNING **: invalid cast from 'GtkLabel' to 'GnomeCanvas'

(etherape:7094): GnomeCanvas-CRITICAL **: gnome_canvas_root: assertion 'GNOME_IS_CANVAS (canvas)' failed

(etherape:7094): GnomeCanvas-CRITICAL **: gnome_canvas_item_new: assertion 'GNOME_IS_CANVAS_GROUP (parent)' failed
**
ERROR:diagram.c:250:addref_canvas_obj: assertion failed: (obj)
unexpected EOF in read_all()
critical: read_all() failed on control socket
Aborted
