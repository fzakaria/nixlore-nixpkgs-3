From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AgdaStdlib: 0.15 -> 0.16
Date: Mon, 06 Aug 2018 16:25:32 +0000
Message-ID: <44550.c410766776@nixpkgs.nixlore.dev>
In-Reply-To: <44550@nixpkgs.nixlore.dev>
References: <44550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44550#issuecomment-410766776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44550&attempt_id=79d8771a-6601-4191-9d4b-fd22ec7d974c)

Attempted: AgdaStdlib

The following builds were skipped because they don't evaluate on x86_64-linux: categories, pretty

Partial log (click to expand)
```
 Checking Relation.Nullary.Universe (/build/source/src/Relation/Nullary/Universe.agda).
 Checking Size (/build/source/src/Size.agda).
 Checking Universe (/build/source/src/Universe.agda).
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/figbbqiq6wvdi9qq70kxvy4zv9zwy2pp-agda-stdlib-0.16
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/figbbqiq6wvdi9qq70kxvy4zv9zwy2pp-agda-stdlib-0.16
checking for references to /build in /nix/store/figbbqiq6wvdi9qq70kxvy4zv9zwy2pp-agda-stdlib-0.16...
/nix/store/figbbqiq6wvdi9qq70kxvy4zv9zwy2pp-agda-stdlib-0.16
```
