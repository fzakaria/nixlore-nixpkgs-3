From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbolt: cleanup
Date: Tue, 30 Oct 2018 22:49:54 +0000
Message-ID: <49495.c434498212@nixpkgs.nixlore.dev>
In-Reply-To: <49495@nixpkgs.nixlore.dev>
References: <49495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49495#issuecomment-434498212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49495&attempt_id=11d5c8be-e207-45f4-a7e1-1606261f7b15)

Attempted: thunderbolt

Partial log (click to expand)
```
shrinking /nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3/bin/tbtadm
shrinking /nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3/bin/tbtacl-write
gzipping man pages under /nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3/bin
patching script interpreter paths in /nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3
/nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3/bin/tbtxdomain: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3/bin/tbtacl: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3...
/nix/store/wlyni0j42mwfsn3vrhyw0jl8pjp8qihn-thunderbolt-0.9.3
```
