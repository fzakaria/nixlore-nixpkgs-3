From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: fix build
Date: Mon, 30 Apr 2018 08:46:33 +0000
Message-ID: <39684.c385341859@nixpkgs.nixlore.dev>
In-Reply-To: <39684@nixpkgs.nixlore.dev>
References: <39684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39684#issuecomment-385341859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39684&attempt_id=28d2ec55-4f13-4d8e-8933-aaca6c6dbd36)

Attempted: notary

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gwlr93170zf0xahqg5pqziysaz3i3whl-notary-0.6.1-bin
shrinking /nix/store/gwlr93170zf0xahqg5pqziysaz3i3whl-notary-0.6.1-bin/bin/notary
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwlr93170zf0xahqg5pqziysaz3i3whl-notary-0.6.1-bin/bin
patching script interpreter paths in /nix/store/gwlr93170zf0xahqg5pqziysaz3i3whl-notary-0.6.1-bin
checking for references to /build in /nix/store/gwlr93170zf0xahqg5pqziysaz3i3whl-notary-0.6.1-bin...
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
/nix/store/gwlr93170zf0xahqg5pqziysaz3i3whl-notary-0.6.1-bin
```
