From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp: 0.0.12 -> 0.0.13
Date: Thu, 28 Jun 2018 01:07:09 +0000
Message-ID: <42690.c400878347@nixpkgs.nixlore.dev>
In-Reply-To: <42690@nixpkgs.nixlore.dev>
References: <42690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42690#issuecomment-400878347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42690&attempt_id=d0bf5991-466b-4290-a0c2-8859dea237d3)

Attempted: marp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13
shrinking /nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13/lib/marp/libffmpeg.so
shrinking /nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13/lib/marp/libnode.so
shrinking /nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13/lib/marp/Marp
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13/lib  /nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13/bin
patching script interpreter paths in /nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13
checking for references to /build in /nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13...
/nix/store/xyisjivarv9zwlwh6nm0i55njfw7dkss-marp-0.0.13
```
