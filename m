From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Sun, 23 Sep 2018 18:47:01 +0000
Message-ID: <46888.c423838279@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-423838279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=ee275dac-14d5-47a6-97e8-6028a42304f7)

Attempted: llvm-manpages

Partial log (click to expand)
```
copying path '/nix/store/4awyl6g81dxidwqp2vg33n7bkrdgwyjd-python2.7-typing-3.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/4zwav0zzanc49arj8q2bsl2zm3k2lnid-python2.7-Sphinx-1.7.8' from 'https://cache.nixos.org'...
building '/nix/store/m4bhlf4w0qn5lw8pckxigskqfkhh6h3a-llvm-manpages-5.0.2.drv'...
/nix/store/mldmlv1q0bg0a7brxz8mdck2mqfasz5f-bootstrap-stage3-binutils-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/mldmlv1q0bg0a7brxz8mdck2mqfasz5f-bootstrap-stage3-binutils-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/mldmlv1q0bg0a7brxz8mdck2mqfasz5f-bootstrap-stage3-binutils-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/mldmlv1q0bg0a7brxz8mdck2mqfasz5f-bootstrap-stage3-binutils-wrapper/nix-support/setup-hook: fork: retry: Resource temporarily unavailable
/nix/store/mldmlv1q0bg0a7brxz8mdck2mqfasz5f-bootstrap-stage3-binutils-wrapper/nix-support/setup-hook: fork: Resource temporarily unavailable
builder for '/nix/store/m4bhlf4w0qn5lw8pckxigskqfkhh6h3a-llvm-manpages-5.0.2.drv' failed with exit code 254
error: build of '/nix/store/m4bhlf4w0qn5lw8pckxigskqfkhh6h3a-llvm-manpages-5.0.2.drv' failed
```
