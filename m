From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.10.1 -> 0.11.2
Date: Thu, 05 Jul 2018 16:41:28 +0000
Message-ID: <43076.c402783203@nixpkgs.nixlore.dev>
In-Reply-To: <43076@nixpkgs.nixlore.dev>
References: <43076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43076#issuecomment-402783203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43076&attempt_id=72062fc3-5bb0-410b-8d57-fd4fced3645b)

Attempted: kitty

Partial log (click to expand)
```
shrinking /nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2/lib/kitty/kitty/glfw-x11.so
shrinking /nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2/bin/.kitty-wrapped
gzipping man pages under /nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2/lib  /nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2/bin
patching script interpreter paths in /nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2
/nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2...
/nix/store/13r0fr3lhy7ivradwrdgp86v74lawng9-kitty-0.11.2
```
