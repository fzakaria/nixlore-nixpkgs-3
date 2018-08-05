From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.06.02 -> 18.08
Date: Sun, 05 Aug 2018 15:00:55 +0000
Message-ID: <44463.c410525921@nixpkgs.nixlore.dev>
In-Reply-To: <44463@nixpkgs.nixlore.dev>
References: <44463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44463#issuecomment-410525921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44463&attempt_id=13a60a9c-bf90-4dbc-b21a-51888edc1b4b)

Attempted: shotcut

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l47nxhh7hrb4w195hc7y4kz7gijxfbaw-shotcut-18.08
shrinking /nix/store/l47nxhh7hrb4w195hc7y4kz7gijxfbaw-shotcut-18.08/bin/.shotcut-wrapped
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l47nxhh7hrb4w195hc7y4kz7gijxfbaw-shotcut-18.08/bin
patching script interpreter paths in /nix/store/l47nxhh7hrb4w195hc7y4kz7gijxfbaw-shotcut-18.08
/nix/store/l47nxhh7hrb4w195hc7y4kz7gijxfbaw-shotcut-18.08/share/shotcut/qml/export-edl/rebuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/l47nxhh7hrb4w195hc7y4kz7gijxfbaw-shotcut-18.08...
postPatchMkspecs
postPatchMkspecs
/nix/store/l47nxhh7hrb4w195hc7y4kz7gijxfbaw-shotcut-18.08
```
