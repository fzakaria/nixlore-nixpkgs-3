From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:16:28 +0000
Message-ID: <35581.c371785366@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371785366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=506d212d-417b-49a9-807f-d7395ab238e7)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4/lib 
patching script interpreter paths in /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4
checking for references to /tmp/nix-build-lua5.2-posix-34.0.4.drv-0 in /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4...
/nix/store/6akxhh5kajz0nhdl16cv7w2mrplpc40s-lua5.1-bit32-5.3.0
/nix/store/92lhv9638sd72syzmsl58zr8wbbnfpm8-lua5.2-bit32-5.3.0
/nix/store/fvji9jwhfyrfx06q8bzzgwkbqhjml2gw-lua5.1-bit32-5.3.0
/nix/store/nkk2wzc9r04ll9prxbi546v0ydyfshf3-lua5.1-posix-34.0.4
/nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4
/nix/store/bm80drb2m6rr73jcqcvn3arg6rfkdhqb-lua5.1-posix-34.0.4
```
