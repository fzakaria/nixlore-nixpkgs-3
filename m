From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.107 -> 1.0.108
Date: Fri, 07 Sep 2018 07:05:10 +0000
Message-ID: <46294.c419343979@nixpkgs.nixlore.dev>
In-Reply-To: <46294@nixpkgs.nixlore.dev>
References: <46294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46294#issuecomment-419343979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46294&attempt_id=11b8e620-07e7-4163-9042-004b17553321)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/ql3azyviwyc6w73h6prk1j2945skfapf-gnumake-4.2.1/bin/make -f"
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108...
/nix/store/sva2sgh638jcxnc2bqkimsxdxlcv4f2i-debootstrap-1.0.108
```
