From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.8 -> 1.12.10
Date: Thu, 09 Aug 2018 01:40:41 +0000
Message-ID: <44789.c411609642@nixpkgs.nixlore.dev>
In-Reply-To: <44789@nixpkgs.nixlore.dev>
References: <44789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44789#issuecomment-411609642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44789&attempt_id=e283411c-0741-4782-8feb-d93ce1c512ab)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xh9sm8nqy07ajlc7va8rs9h9j0h5dsi1-dbus-1.12.10-lib/lib
patching script interpreter paths in /nix/store/xh9sm8nqy07ajlc7va8rs9h9j0h5dsi1-dbus-1.12.10-lib
checking for references to /build in /nix/store/xh9sm8nqy07ajlc7va8rs9h9j0h5dsi1-dbus-1.12.10-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/58dis8kla61569ybgglyyffqi615wk00-dbus-1.12.10-doc
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/58dis8kla61569ybgglyyffqi615wk00-dbus-1.12.10-doc
checking for references to /build in /nix/store/58dis8kla61569ybgglyyffqi615wk00-dbus-1.12.10-doc...
Moving /nix/store/s892qdqhk2hsm4gn52iby0by9hpm6xlq-dbus-1.12.10/bin/dbus-launch to /nix/store/xh9sm8nqy07ajlc7va8rs9h9j0h5dsi1-dbus-1.12.10-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/s892qdqhk2hsm4gn52iby0by9hpm6xlq-dbus-1.12.10/bin': Directory not empty
/nix/store/s892qdqhk2hsm4gn52iby0by9hpm6xlq-dbus-1.12.10
```
