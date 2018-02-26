From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd cross compilation
Date: Mon, 26 Feb 2018 12:40:02 +0000
Message-ID: <35666.c368487372@nixpkgs.nixlore.dev>
In-Reply-To: <35666@nixpkgs.nixlore.dev>
References: <35666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35666#issuecomment-368487372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35666&attempt_id=7cc0f2ef-a142-4de9-b76c-923465d997c4)

Partial log (click to expand)
```
warning: working around a Linux kernel bug by creating a hole of 57344 bytes in ‘/nix/store/m7rs1ygymv1a2hadn18b5f89giv1gsvf-systemd-237/lib/systemd/system-generators/systemd-fstab-generator’
warning: working around a Linux kernel bug by creating a hole of 61440 bytes in ‘/nix/store/m7rs1ygymv1a2hadn18b5f89giv1gsvf-systemd-237/lib/systemd/system-generators/systemd-hibernate-resume-generator’
warning: working around a Linux kernel bug by creating a hole of 57344 bytes in ‘/nix/store/m7rs1ygymv1a2hadn18b5f89giv1gsvf-systemd-237/lib/systemd/system-generators/systemd-gpt-auto-generator’
warning: working around a Linux kernel bug by creating a hole of 61440 bytes in ‘/nix/store/m7rs1ygymv1a2hadn18b5f89giv1gsvf-systemd-237/lib/systemd/system-generators/systemd-system-update-generator’
/nix/store/k54b2y2zw2djqf3crw019h7p6mhrxnhq-libapparmor-2.12.0
/nix/store/qvisgqs7a94a31w1cqg38ccikjfg97br-libgcrypt-1.8.2
/nix/store/991gp2nq88brj9j961y286fhgrxv2gy8-libidn2-2.0.4-bin
/nix/store/zaz2kklrvsvnvf43482rvsgwmh0jamlp-lzip-1.19
/nix/store/58pwcbkqs3451qadd0q3fzk9xigww5fs-meson-0.44.0
/nix/store/m7rs1ygymv1a2hadn18b5f89giv1gsvf-systemd-237
```
