From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: 0.9.5 -> 0.9.6
Date: Wed, 28 Mar 2018 06:58:21 +0000
Message-ID: <37967.c376782178@nixpkgs.nixlore.dev>
In-Reply-To: <37967@nixpkgs.nixlore.dev>
References: <37967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37967#issuecomment-376782178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37967&attempt_id=bbe2a669-d9ba-4ad4-aad2-ee792427f785)

Attempted: shaarli

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cb2wns2vr8xfmbglwhhrip5v939m2fz9-shaarli-0.9.6
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/cb2wns2vr8xfmbglwhhrip5v939m2fz9-shaarli-0.9.6
checking for references to /build in /nix/store/cb2wns2vr8xfmbglwhhrip5v939m2fz9-shaarli-0.9.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/zrd66wys4xzl3l4d0f4cfvjxb912s5cc-shaarli-0.9.6-doc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zrd66wys4xzl3l4d0f4cfvjxb912s5cc-shaarli-0.9.6-doc
checking for references to /build in /nix/store/zrd66wys4xzl3l4d0f4cfvjxb912s5cc-shaarli-0.9.6-doc...
/nix/store/cb2wns2vr8xfmbglwhhrip5v939m2fz9-shaarli-0.9.6
```
