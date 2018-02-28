From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openntpd: 6.2p1 -> 6.2p3
Date: Wed, 28 Feb 2018 02:36:33 +0000
Message-ID: <35938.c369101169@nixpkgs.nixlore.dev>
In-Reply-To: <35938@nixpkgs.nixlore.dev>
References: <35938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35938#issuecomment-369101169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35938&attempt_id=b7268bfe-78bf-4a5a-9cc9-2877aa193a75)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-openntpd-6.2p3.drv-0/openntpd-6.2p3'
make[1]: Leaving directory '/private/tmp/nix-build-openntpd-6.2p3.drv-0/openntpd-6.2p3'
post-installation fixup
gzipping man pages under /nix/store/b4yiqksbnhvf0gxnf9dk4r6ifv1anpxb-openntpd-6.2p3/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4yiqksbnhvf0gxnf9dk4r6ifv1anpxb-openntpd-6.2p3/sbin
patching script interpreter paths in /nix/store/b4yiqksbnhvf0gxnf9dk4r6ifv1anpxb-openntpd-6.2p3
moving /nix/store/b4yiqksbnhvf0gxnf9dk4r6ifv1anpxb-openntpd-6.2p3/sbin/* to /nix/store/b4yiqksbnhvf0gxnf9dk4r6ifv1anpxb-openntpd-6.2p3/bin
/nix/store/b4yiqksbnhvf0gxnf9dk4r6ifv1anpxb-openntpd-6.2p3
```
