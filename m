From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipvsadm: init at 1.29
Date: Thu, 25 Jan 2018 02:28:46 +0000
Message-ID: <34235.r91397155@nixpkgs.nixlore.dev>
In-Reply-To: <34235@nixpkgs.nixlore.dev>
References: <34235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34235#pullrequestreview-91397155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
gzipping man pages under /nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29/sbin 
patching script interpreter paths in /nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29
/nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29/sbin/ipvsadm-save: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29/sbin/ipvsadm-restore: interpreter directive changed from "/bin/bash" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash"
/nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29/etc/rc.d/init.d/ipvsadm: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-ipvsadm-1.29.drv-0 in /nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29...
moving /nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29/sbin/* to /nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29/bin
/nix/store/3d3wlz7ga0mzhll2dw3fvk22ga16k0ih-ipvsadm-1.29
```
