From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix gnome urls
Date: Tue, 29 May 2018 09:24:29 +0000
Message-ID: <41198.c392711695@nixpkgs.nixlore.dev>
In-Reply-To: <41198@nixpkgs.nixlore.dev>
References: <41198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41198#issuecomment-392711695
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41198&attempt_id=e9be1966-75bd-491b-b5e6-f8091157ed68)

Attempted: dia, glib-networking, gnome2.gtksourceview, gnome3.libcroco

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome-desktop-testing, gnome2.vte, gnome3.nemiver, libhttpseverywhere, planner

Partial log (click to expand)
```
/nix/store/rbdnk1rc0agnq2r26qyqdlmqjnvgini4-gtk-mac-integration-2.0.8/lib/libgtkmacintegration-gtk3.2.dylib: fixing dylib
/nix/store/rbdnk1rc0agnq2r26qyqdlmqjnvgini4-gtk-mac-integration-2.0.8/lib/libgtkmacintegration-gtk3.2.dylib: fixing dylib
/nix/store/rbdnk1rc0agnq2r26qyqdlmqjnvgini4-gtk-mac-integration-2.0.8/lib/libgtkmacintegration-gtk3.2.dylib: fixing dylib
/nix/store/rbdnk1rc0agnq2r26qyqdlmqjnvgini4-gtk-mac-integration-2.0.8/lib/libgtkmacintegration-gtk3.2.dylib: fixing dylib
/nix/store/rbdnk1rc0agnq2r26qyqdlmqjnvgini4-gtk-mac-integration-2.0.8/lib/libgtkmacintegration-gtk3.2.dylib: fixing dylib
/nix/store/rbdnk1rc0agnq2r26qyqdlmqjnvgini4-gtk-mac-integration-2.0.8/lib/libgtkmacintegration-gtk3.2.dylib: fixing dylib
/nix/store/rbdnk1rc0agnq2r26qyqdlmqjnvgini4-gtk-mac-integration-2.0.8/lib/libgtkmacintegration-gtk3.2.dylib: fixing dylib
cannot build derivation '/nix/store/gxx5k902li3jnr5ijz89iibx0zp28pbv-dia-0.97.3.20170622.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7p17d8mirqidkyx8hvmrkwphy5ncmyxh-gtksourceview-2.10.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7p17d8mirqidkyx8hvmrkwphy5ncmyxh-gtksourceview-2.10.5.drv', '/nix/store/gxx5k902li3jnr5ijz89iibx0zp28pbv-dia-0.97.3.20170622.drv' failed
```
