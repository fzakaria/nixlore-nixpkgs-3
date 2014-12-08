From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package for the Polari IRC app
Date: Mon, 08 Dec 2014 17:26:47 +0000
Message-ID: <5264.c66151643@nixpkgs.nixlore.dev>
In-Reply-To: <5264@nixpkgs.nixlore.dev>
References: <5264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5264#issuecomment-66151643
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another error now:

```
$ ./result/bin/polari 

(polari:18934): Gdk-WARNING **: The GDK_NATIVE_WINDOWS environment variable is not supported in GTK3.
See the documentation for gdk_window_ensure_native() on how to get native windows.

(polari:18934): GLib-GIO-ERROR **: Settings schema 'org.gnome.polari' is not installed

Trace/breakpoint trap
```
