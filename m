From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix remaining 4.14 libelf outbreak
Date: Fri, 19 Jan 2018 14:08:57 +0000
Message-ID: <34045.r90121070@nixpkgs.nixlore.dev>
In-Reply-To: <34045@nixpkgs.nixlore.dev>
References: <34045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34045#pullrequestreview-90121070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14/lib  /nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14/libexec  /nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14/bin  /nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14/sbin 
patching script interpreter paths in /nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14
checking for references to /tmp/nix-build-openafs-1.6.22.1-4.14.14.drv-0 in /nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14...
wrong ELF type
moving /nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14/sbin/* to /nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14/bin
/nix/store/ajxkpizn4bv93lahcx6cn7yh02s995lm-openafs-1.6.22.1-4.14.14
/nix/store/hv4cnp045q09z60kh92793vjx8hk8qhp-linux-phc-intel-0.4.0-rev24-4.14.14
/nix/store/yx8nh7zgkrx7vvrycdaxyc2la3ynqms2-v4l2loopback-0.9.1-4.14.14
/nix/store/23q2kb2r3cm95r8qaldryldb2in2p5i0-vhba-20170610
```
