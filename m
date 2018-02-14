From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eprover: fix build in non-GCC environments
Date: Wed, 14 Feb 2018 22:57:14 +0000
Message-ID: <34986.c365772987@nixpkgs.nixlore.dev>
In-Reply-To: <34986@nixpkgs.nixlore.dev>
References: <34986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34986#issuecomment-365772987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34986&attempt_id=ae452b5b-6017-48bb-8576-0d209d5f6b9c)

Partial log (click to expand)
```
shrinking /nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0/bin/epclextract
shrinking /nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0/bin/eprover
gzipping man pages under /nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0/bin
patching script interpreter paths in /nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0
/nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0/bin/eproof_ram: interpreter directive changed from "/bin/bash -f" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash -f"
/nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0/bin/eproof: interpreter directive changed from "/bin/bash -f" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash -f"
checking for references to /build in /nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0...
/nix/store/knyaxsvik9w3wikpkmd4850gpjg0hahd-eprover-2.0
```
