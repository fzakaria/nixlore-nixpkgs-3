From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 0.1.31 -> 0.1.32
Date: Thu, 08 Nov 2018 09:48:25 +0000
Message-ID: <49897.c436935329@nixpkgs.nixlore.dev>
In-Reply-To: <49897@nixpkgs.nixlore.dev>
References: <49897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49897#issuecomment-436935329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49897&attempt_id=808572c4-370b-436c-9beb-b052b0fb95d0)

Attempted: skopeo

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nh604yg8w9nynbggfpy5l3ymgv0cbi6n-skopeo-0.1.32-bin/bin
patching script interpreter paths in /nix/store/nh604yg8w9nynbggfpy5l3ymgv0cbi6n-skopeo-0.1.32-bin
checking for references to /build in /nix/store/nh604yg8w9nynbggfpy5l3ymgv0cbi6n-skopeo-0.1.32-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/wihd2rjqfd9xnkvr7md3g0aa91ykcnf2-skopeo-0.1.32-man
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wihd2rjqfd9xnkvr7md3g0aa91ykcnf2-skopeo-0.1.32-man
checking for references to /build in /nix/store/wihd2rjqfd9xnkvr7md3g0aa91ykcnf2-skopeo-0.1.32-man...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/nh604yg8w9nynbggfpy5l3ymgv0cbi6n-skopeo-0.1.32-bin
```
