From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uget-integrator: init at 1.0.0
Date: Mon, 30 Apr 2018 03:05:52 +0000
Message-ID: <39701.c385305562@nixpkgs.nixlore.dev>
In-Reply-To: <39701@nixpkgs.nixlore.dev>
References: <39701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39701#issuecomment-385305562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39701&attempt_id=74c64c98-ba0c-4196-9d23-5b1dd630dedd)

Attempted: uget-integrator

Partial log (click to expand)
```
no Makefile, doing nothing
installing
wrapping `/nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0/bin/uget-integrator'...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0/lib  /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0/bin
patching script interpreter paths in /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0
checking for references to /build in /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0...
/nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0
```
