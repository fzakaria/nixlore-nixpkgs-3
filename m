From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.46.1 -> 0.47.0
Date: Fri, 13 Jul 2018 16:19:35 +0000
Message-ID: <42994.c404881880@nixpkgs.nixlore.dev>
In-Reply-To: <42994@nixpkgs.nixlore.dev>
References: <42994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42994#issuecomment-404881880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42994&attempt_id=13b3a6e3-073e-44ed-96da-e14cbf57a482)

Attempted: json-glib, systemd

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9pa4a6vdng94cc4jq434pslmx59pfdxi-json-glib-1.4.2/lib  /nix/store/9pa4a6vdng94cc4jq434pslmx59pfdxi-json-glib-1.4.2/libexec  /nix/store/9pa4a6vdng94cc4jq434pslmx59pfdxi-json-glib-1.4.2/bin
patching script interpreter paths in /nix/store/9pa4a6vdng94cc4jq434pslmx59pfdxi-json-glib-1.4.2
checking for references to /build in /nix/store/9pa4a6vdng94cc4jq434pslmx59pfdxi-json-glib-1.4.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/p1gg6jrlifvw1bldbljf79g6slmi5z6c-json-glib-1.4.2-dev
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p1gg6jrlifvw1bldbljf79g6slmi5z6c-json-glib-1.4.2-dev/lib
patching script interpreter paths in /nix/store/p1gg6jrlifvw1bldbljf79g6slmi5z6c-json-glib-1.4.2-dev
checking for references to /build in /nix/store/p1gg6jrlifvw1bldbljf79g6slmi5z6c-json-glib-1.4.2-dev...
/nix/store/9pa4a6vdng94cc4jq434pslmx59pfdxi-json-glib-1.4.2
/nix/store/gqc251857gpd1cviinkyrg2d65n33zd8-systemd-238
```
