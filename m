From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.3 -> 1.14.4
Date: Wed, 08 Aug 2018 06:14:19 +0000
Message-ID: <44671.c411297649@nixpkgs.nixlore.dev>
In-Reply-To: <44671@nixpkgs.nixlore.dev>
References: <44671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44671#issuecomment-411297649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44671&attempt_id=9cb199b6-96fa-4fb4-8082-dcac2e713f6d)

Attempted: wesnoth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4
shrinking /nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4/bin/wesnothd
shrinking /nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4/bin/wesnoth
gzipping man pages under /nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4/bin
patching script interpreter paths in /nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4
/nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4/share/wesnoth/data/tools/unit_tree/update-wmlunits: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4...
/nix/store/721h82pq585zcy2zi208ck7wc0cdl5dg-wesnoth-1.14.4
```
