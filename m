From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.10.1 -> 0.5.10.2
Date: Mon, 21 May 2018 03:06:33 +0000
Message-ID: <40861.c390541281@nixpkgs.nixlore.dev>
In-Reply-To: <40861@nixpkgs.nixlore.dev>
References: <40861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40861#issuecomment-390541281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40861&attempt_id=048b56ad-ebc9-4621-a675-578b1fcdb043)

Attempted: dash

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-dash-0.5.10.2.drv-0/dash-0.5.10.2'
make[1]: Leaving directory '/private/tmp/nix-build-dash-0.5.10.2.drv-0/dash-0.5.10.2'
post-installation fixup
gzipping man pages under /nix/store/484xxrl4n4iiz1bp0pkjxz9hv47k4wc4-dash-0.5.10.2/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/484xxrl4n4iiz1bp0pkjxz9hv47k4wc4-dash-0.5.10.2/bin
patching script interpreter paths in /nix/store/484xxrl4n4iiz1bp0pkjxz9hv47k4wc4-dash-0.5.10.2
/nix/store/484xxrl4n4iiz1bp0pkjxz9hv47k4wc4-dash-0.5.10.2
```
