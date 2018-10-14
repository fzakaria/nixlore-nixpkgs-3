From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] SAGA, SAGA LTS release, dependencies and QGIS SAGA plugin
Date: Sun, 14 Oct 2018 18:56:42 +0000
Message-ID: <39125.c429652167@nixpkgs.nixlore.dev>
In-Reply-To: <39125@nixpkgs.nixlore.dev>
References: <39125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39125#issuecomment-429652167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39125&attempt_id=81670727-88a3-4df6-8dad-dc05c352dbfe)

Attempted: saga, saga_2_3_2

Partial log (click to expand)
```
wrapping `/nix/store/hfwqbqkzi9vg4jcnr8ylqj5r1f7fjys3-gdal-2.3.2/bin/rgb2pct.py'...
glibPreFixupPhase
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfwqbqkzi9vg4jcnr8ylqj5r1f7fjys3-gdal-2.3.2/lib  /nix/store/hfwqbqkzi9vg4jcnr8ylqj5r1f7fjys3-gdal-2.3.2/bin
patching script interpreter paths in /nix/store/hfwqbqkzi9vg4jcnr8ylqj5r1f7fjys3-gdal-2.3.2
/nix/store/hfwqbqkzi9vg4jcnr8ylqj5r1f7fjys3-gdal-2.3.2/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
cannot build derivation '/nix/store/fi3h7fij1ycwj7h5havki9b1danhdrrp-saga-2.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y60g3m59pyqdl9xw7bxjpaax4jv2pz8b-saga-6.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fi3h7fij1ycwj7h5havki9b1danhdrrp-saga-2.3.2.drv', '/nix/store/y60g3m59pyqdl9xw7bxjpaax4jv2pz8b-saga-6.3.0.drv' failed
```
