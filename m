From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: fix build
Date: Sun, 29 Apr 2018 20:56:47 +0000
Message-ID: <39684.c385281037@nixpkgs.nixlore.dev>
In-Reply-To: <39684@nixpkgs.nixlore.dev>
References: <39684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39684#issuecomment-385281037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39684&attempt_id=8dbfbeff-a305-475f-a88a-5d8e2a8c9504)

Attempted: notary

Partial log (click to expand)
```
ok      github.com/theupdateframework/notary/client     180.424s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jaxml6885qglzl4w3jd9garjs0i3jbcf-notary-0.6.1-bin
shrinking /nix/store/jaxml6885qglzl4w3jd9garjs0i3jbcf-notary-0.6.1-bin/bin/notary
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jaxml6885qglzl4w3jd9garjs0i3jbcf-notary-0.6.1-bin/bin
patching script interpreter paths in /nix/store/jaxml6885qglzl4w3jd9garjs0i3jbcf-notary-0.6.1-bin
checking for references to /build in /nix/store/jaxml6885qglzl4w3jd9garjs0i3jbcf-notary-0.6.1-bin...
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
```
