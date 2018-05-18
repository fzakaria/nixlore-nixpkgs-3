From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Fri, 18 May 2018 06:37:24 +0000
Message-ID: <36109.c390109508@nixpkgs.nixlore.dev>
In-Reply-To: <36109@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#issuecomment-390109508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36109&attempt_id=4e2eb76b-3cf0-47cc-8ff5-ed1b3a29c337)

Attempted: neovim-gtk

Partial log (click to expand)
```
patching sources
configuring
building
Running cargo build --release
error: no matching version `= 0.4.1` found for package `cairo-rs`
location searched: registry `https://github.com/rust-lang/crates.io-index`
versions found: 0.3.0
required by package `nvim-gtk v0.2.0 (file:///build/source)`
builder for '/nix/store/2pxqpyk811k4hrlhd0jpsljwx1d2bfih-neovim-gtk-0.1.1.drv' failed with exit code 101
error: build of '/nix/store/2pxqpyk811k4hrlhd0jpsljwx1d2bfih-neovim-gtk-0.1.1.drv' failed
```
