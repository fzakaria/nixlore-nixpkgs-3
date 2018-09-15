From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: skip flaky os/exec TestExtraFiles
Date: Sat, 15 Sep 2018 21:51:11 +0000
Message-ID: <46706.c421640842@nixpkgs.nixlore.dev>
In-Reply-To: <46706@nixpkgs.nixlore.dev>
References: <46706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46706#issuecomment-421640842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46706&attempt_id=8655fc8a-2a3b-402d-ba30-71393724fea4)

Attempted: go_1_11

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
cannot find section .dynamic
/nix/store/9i6q942h55c4hici0n56da2kd30dggfj-go-1.11
```
