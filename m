From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.25.1 -> 2.26.0
Date: Sat, 28 Mar 2020 09:52:15 +0000
Message-ID: <83210.c605421273@nixpkgs.nixlore.dev>
In-Reply-To: <83210@nixpkgs.nixlore.dev>
References: <83210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83210#issuecomment-605421273
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please test updates before pull requesting

```
Builder called die: Cannot wrap '/nix/store/axaaff3b0lh56ilvqmh2k7zf9yawflna-git-2.26.0/share/git/contrib/credential/netrc/git-credential-netrc' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/am1bk5wlgz4i5x5vpcmb26lscd2z9gwh-hook/nix-support/setup-hook
36 makeWrapper /nix/store/am1bk5wlgz4i5x5vpcmb26lscd2z9gwh-hook/nix-support/setup-hook
133 _callImplicitHook /nix/store/h1fh4y7vkhh46x6z6g032jrmv71bx8km-stdenv-linux/setup
98 _eval /nix/store/h1fh4y7vkhh46x6z6g032jrmv71bx8km-stdenv-linux/setup
41 runHook /nix/store/h1fh4y7vkhh46x6z6g032jrmv71bx8km-stdenv-linux/setup
1109 installPhase /nix/store/h1fh4y7vkhh46x6z6g032jrmv71bx8km-stdenv-linux/setup
1299 genericBuild /nix/store/h1fh4y7vkhh46x6z6g032jrmv71bx8km-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for '/nix/store/dw1yldxiwkf2gcbzk01vb159lhrradp8-git-2.26.0.drv' failed with exit code 1
```
