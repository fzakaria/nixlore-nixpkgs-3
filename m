From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: fix darwin build
Date: Mon, 19 Nov 2018 20:22:34 +0000
Message-ID: <49708.c440029333@nixpkgs.nixlore.dev>
In-Reply-To: <49708@nixpkgs.nixlore.dev>
References: <49708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49708#issuecomment-440029333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49708&attempt_id=fc54737f-59ce-4447-b8a1-ed0354c1a64c)

Attempted: nix-index

Partial log (click to expand)
```
   Compiling hyper v0.11.27
   Compiling nix-index v0.1.2 (/private/tmp/nix-build-nix-index-0.1.2.drv-0/source)
    Finished release [optimized + debuginfo] target(s) in 5m 04s
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8c102vqjk6bzibbs10r4ahali0arpwvz-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/8c102vqjk6bzibbs10r4ahali0arpwvz-nix-index-0.1.2
/nix/store/8c102vqjk6bzibbs10r4ahali0arpwvz-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/8c102vqjk6bzibbs10r4ahali0arpwvz-nix-index-0.1.2
```
