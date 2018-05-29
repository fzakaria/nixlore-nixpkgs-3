From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkd: dontStrip as a workaround for binutils strip problem
Date: Tue, 29 May 2018 22:06:05 +0000
Message-ID: <41226.c392961879@nixpkgs.nixlore.dev>
In-Reply-To: <41226@nixpkgs.nixlore.dev>
References: <41226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41226#issuecomment-392961879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41226&attempt_id=e2ef727c-bbf0-4b94-abf1-c780f91360e7)

Attempted: gtkd

Partial log (click to expand)
```
peas/PluginManagerView.d
peasc/peas.d
peasc/peastypes.d
install -m 644 peasd-3.pc /nix/store/c3cmgysgd34vmd1wsk3wvbl05rm4wrvr-gtkd-3.6.5/share/pkgconfig
install -m 644 libpeasd-3.a /nix/store/c3cmgysgd34vmd1wsk3wvbl05rm4wrvr-gtkd-3.6.5/lib/
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c3cmgysgd34vmd1wsk3wvbl05rm4wrvr-gtkd-3.6.5
patching script interpreter paths in /nix/store/c3cmgysgd34vmd1wsk3wvbl05rm4wrvr-gtkd-3.6.5
checking for references to /build in /nix/store/c3cmgysgd34vmd1wsk3wvbl05rm4wrvr-gtkd-3.6.5...
```
