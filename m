From: "TerkiKerel" <TerkiKerel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera does not starts
Date: Mon, 08 Jan 2018 10:25:57 +0000
Message-ID: <33479.c355929542@nixpkgs.nixlore.dev>
In-Reply-To: <33479@nixpkgs.nixlore.dev>
References: <33479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33479#issuecomment-355929542
X-GitHub-Login: TerkiKerel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill your command worked. opera started.

(please upgrade opera to 50. version :) )

I dont know if it matters but it gives this output:

Gtk-Message: Failed to load module "canberra-gtk-module"
Gtk-Message: Failed to load module "canberra-gtk-module"
[0108/132251.102077:ERROR:gconf_listener.cc(116)] Error with gconf key '/apps/metacity/general': Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Method "GetIOR" with signature "" on interface "org.gnome.GConf" doesn't exist
)
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
[0108/132254.382225:ERROR:gl_context_glx.cc(186)] Failed to create GL context with glXCreateContextAttribsARB.
[0108/132254.396090:ERROR:gpu_info_collector.cc(51)] gl::init::CreateGLContext failed
[0108/132254.396138:ERROR:gpu_info_collector.cc(119)] Could not create context for info collection.
[0108/132254.396176:ERROR:gpu_init.cc(96)] gpu::CollectGraphicsInfo failed (fatal).
[0108/132254.722438:ERROR:gpu_child_thread.cc(255)] Exiting GPU process due to errors during initialization
[0108/132255.225314:ERROR:browser_gpu_channel_host_factory.cc(103)] Failed to launch GPU process.
