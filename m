From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.5.7 -> 2.6.2
Date: Tue, 27 Feb 2018 06:28:20 +0000
Message-ID: <35832.c368761658@nixpkgs.nixlore.dev>
In-Reply-To: <35832@nixpkgs.nixlore.dev>
References: <35832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35832#issuecomment-368761658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35832&attempt_id=4f9dbc6b-7134-459b-8eac-e7f16dda50f0)

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxbxxjs2kah9d9kkz78igcj4wjiax0i6-lynis-2.6.2/bin
patching script interpreter paths in /nix/store/qxbxxjs2kah9d9kkz78igcj4wjiax0i6-lynis-2.6.2
/nix/store/qxbxxjs2kah9d9kkz78igcj4wjiax0i6-lynis-2.6.2/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/qxbxxjs2kah9d9kkz78igcj4wjiax0i6-lynis-2.6.2
```
