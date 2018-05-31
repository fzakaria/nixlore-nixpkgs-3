From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.13.0
Date: Thu, 31 May 2018 07:54:51 +0000
Message-ID: <41303.c393443716@nixpkgs.nixlore.dev>
In-Reply-To: <41303@nixpkgs.nixlore.dev>
References: <41303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41303#issuecomment-393443716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41303&attempt_id=25ca8484-9a8f-404d-bb8b-48f4e1e6bf4a)

Attempted: bind

Partial log (click to expand)
```
gzipping man pages under /nix/store/0f8djxaz7sx4mc2kki9dkk297qmxr2px-bind-9.13.0-man/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0f8djxaz7sx4mc2kki9dkk297qmxr2px-bind-9.13.0-man
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1kv5qs4rmhyhpazlq1fjg0sn9zrlixyq-bind-9.13.0-dnsutils/bin
patching script interpreter paths in /nix/store/1kv5qs4rmhyhpazlq1fjg0sn9zrlixyq-bind-9.13.0-dnsutils
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cm43q831p6gb7xcf2kqa5r8abxgamd2l-bind-9.13.0-host/bin
patching script interpreter paths in /nix/store/cm43q831p6gb7xcf2kqa5r8abxgamd2l-bind-9.13.0-host
/nix/store/5szy3y7c9fmjph3xyjrbgmvdkiga544p-bind-9.13.0
```
