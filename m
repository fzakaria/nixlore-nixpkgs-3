From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 25 Nov 2017 00:26:27 +0000
Message-ID: <31150.r78991706@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#pullrequestreview-78991706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
patching script interpreter paths in /nix/store/dxmhf9r5glkkbnsj1diznb84vdlwj0cw-rust_serde_derive-1.0.19
checking for references to /tmp/nix-build-rust_serde_derive-1.0.19.drv-0 in /nix/store/dxmhf9r5glkkbnsj1diznb84vdlwj0cw-rust_serde_derive-1.0.19...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awwzf4faa1wyiv40vbar7rc6x0byg1gk-rust_clap-2.27.1
stripping (with flags -S) in /nix/store/awwzf4faa1wyiv40vbar7rc6x0byg1gk-rust_clap-2.27.1/lib 
patching script interpreter paths in /nix/store/awwzf4faa1wyiv40vbar7rc6x0byg1gk-rust_clap-2.27.1
checking for references to /tmp/nix-build-rust_clap-2.27.1.drv-0 in /nix/store/awwzf4faa1wyiv40vbar7rc6x0byg1gk-rust_clap-2.27.1...
cannot build derivation ‘/nix/store/8iin7d0wh8rdhkmq1fdzkxz792gnj7lf-rust_carnix-0.4.8.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/8iin7d0wh8rdhkmq1fdzkxz792gnj7lf-rust_carnix-0.4.8.drv’ failed
```
