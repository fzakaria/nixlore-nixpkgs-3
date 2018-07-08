From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.312 -> 0.313
Date: Sun, 08 Jul 2018 07:56:28 +0000
Message-ID: <43195.c403270022@nixpkgs.nixlore.dev>
In-Reply-To: <43195@nixpkgs.nixlore.dev>
References: <43195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43195#issuecomment-403270022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43195&attempt_id=1224f059-234b-46cd-9743-08f8788f4431)

Attempted: hwdata

Partial log (click to expand)
```
done
mkdir -p -m 755 /nix/store/q7cj4jh3pf1g9wlhsmz8034mi6ljink0-hwdata-0.313/lib/modprobe.d
install -m 644 -T blacklist.conf /nix/store/q7cj4jh3pf1g9wlhsmz8034mi6ljink0-hwdata-0.313/lib/modprobe.d/dist-blacklist.conf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q7cj4jh3pf1g9wlhsmz8034mi6ljink0-hwdata-0.313
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q7cj4jh3pf1g9wlhsmz8034mi6ljink0-hwdata-0.313/lib
patching script interpreter paths in /nix/store/q7cj4jh3pf1g9wlhsmz8034mi6ljink0-hwdata-0.313
checking for references to /build in /nix/store/q7cj4jh3pf1g9wlhsmz8034mi6ljink0-hwdata-0.313...
/nix/store/q7cj4jh3pf1g9wlhsmz8034mi6ljink0-hwdata-0.313
```
