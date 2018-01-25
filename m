From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipvsadm: init at 1.29
Date: Thu, 25 Jan 2018 03:53:22 +0000
Message-ID: <34235.r91406947@nixpkgs.nixlore.dev>
In-Reply-To: <34235@nixpkgs.nixlore.dev>
References: <34235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34235#pullrequestreview-91406947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
gzipping man pages under /nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29/sbin
patching script interpreter paths in /nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29
/nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29/etc/rc.d/init.d/ipvsadm: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29/sbin/ipvsadm-save: interpreter directive changed from "/bin/bash" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash"
/nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29/sbin/ipvsadm-restore: interpreter directive changed from "/bin/bash" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29...
moving /nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29/sbin/* to /nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29/bin
/nix/store/dayzpn1dysacmaw444inn8z1vbzlq0xs-ipvsadm-1.29
```
