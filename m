From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.6.3 -> 5.7.1
Date: Wed, 03 Oct 2018 09:05:40 +0000
Message-ID: <47721.c426563770@nixpkgs.nixlore.dev>
In-Reply-To: <47721@nixpkgs.nixlore.dev>
References: <47721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47721#issuecomment-426563770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47721&attempt_id=ff2702d5-7ae0-47ee-a3fb-ff068578a4a7)

Attempted: strongswan

Partial log (click to expand)
```
make[1]: Leaving directory '/build/strongswan-5.7.1'
post-installation fixup
gzipping man pages under /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/lib  /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/libexec  /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/bin  /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/sbin
patching script interpreter paths in /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1
/nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1...
moving /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/sbin/* to /nix/store/dwhw565wzv9q4v2ajjcmc8mdm18arrm2-strongswan-5.7.1/bin
```
