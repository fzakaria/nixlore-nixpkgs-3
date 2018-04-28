From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen_4_10: fix qemu-xen build error (memfd)
Date: Sat, 28 Apr 2018 23:36:42 +0000
Message-ID: <39663.c385212677@nixpkgs.nixlore.dev>
In-Reply-To: <39663@nixpkgs.nixlore.dev>
References: <39663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39663#issuecomment-385212677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39663&attempt_id=8cb4d6d7-f34b-45a7-a473-18e1ce10da5c)

Attempted: xen_4_10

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
cannot find section .dynamic
moving /nix/store/10vnq64pm93kh2lda2lcvidk6m3i3rn7-xen-4.10.0/sbin/* to /nix/store/10vnq64pm93kh2lda2lcvidk6m3i3rn7-xen-4.10.0/bin
```
