From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [18.03] Security backport for fuse (CVE-2018-10906)
Date: Thu, 25 Oct 2018 20:50:41 +0000
Message-ID: <48757.c433200892@nixpkgs.nixlore.dev>
In-Reply-To: <48757@nixpkgs.nixlore.dev>
References: <48757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48757#issuecomment-433200892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48757&attempt_id=d60af37f-5748-4ba9-93c2-2c760ea3a5a1)

Attempted: xen

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
moving /nix/store/xyfd2zj21byc3xcxdxv2hw5b7wvhaz2n-xen-4.8.2/sbin/* to /nix/store/xyfd2zj21byc3xcxdxv2hw5b7wvhaz2n-xen-4.8.2/bin
/nix/store/xyfd2zj21byc3xcxdxv2hw5b7wvhaz2n-xen-4.8.2
```
