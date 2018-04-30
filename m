From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uget-integrator: init at 1.0.0
Date: Mon, 30 Apr 2018 11:24:07 +0000
Message-ID: <39701.c385371404@nixpkgs.nixlore.dev>
In-Reply-To: <39701@nixpkgs.nixlore.dev>
References: <39701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39701#issuecomment-385371404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39701&attempt_id=ee6f895f-59e8-43cd-9408-33b55dc09ebc)

Attempted: libindicator-gtk3, uget-integrator

Partial log (click to expand)
```
installing
wrapping `/nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0/bin/uget-integrator'...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0/lib  /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0/bin
patching script interpreter paths in /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0
checking for references to /build in /nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0...
/nix/store/y62s6nnl1m85fzil0a58lrafmc1q85yb-libindicator-gtk3-12.10.1
/nix/store/w9dski9g1c1dqvhnchhgjgla6zyl4n17-uget-integrator-1.0.0
```
