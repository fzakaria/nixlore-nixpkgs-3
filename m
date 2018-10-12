From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.40.0 -> 0.42.2
Date: Fri, 12 Oct 2018 13:41:31 +0000
Message-ID: <48236.c429329547@nixpkgs.nixlore.dev>
In-Reply-To: <48236@nixpkgs.nixlore.dev>
References: <48236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48236#issuecomment-429329547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48236&attempt_id=f98d4f46-90d8-49f9-ba5c-dc6515449d3b)

Attempted: rust-bindgen

Partial log (click to expand)
```
   Compiling cexpr v0.3.0
   Compiling env_logger v0.5.13
    Finished release [optimized] target(s) in 1m 46s
installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a040hjlfyaf44fpj43i1d34j9rm52b4n-rust-bindgen-0.42.2/bin
patching script interpreter paths in /nix/store/a040hjlfyaf44fpj43i1d34j9rm52b4n-rust-bindgen-0.42.2
/nix/store/a040hjlfyaf44fpj43i1d34j9rm52b4n-rust-bindgen-0.42.2/bin/bindgen: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/a040hjlfyaf44fpj43i1d34j9rm52b4n-rust-bindgen-0.42.2
```
