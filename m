From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jackett: 0.10.304 -> 0.10.365
Date: Mon, 22 Oct 2018 19:26:54 +0000
Message-ID: <48821.c431948565@nixpkgs.nixlore.dev>
In-Reply-To: <48821@nixpkgs.nixlore.dev>
References: <48821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48821#issuecomment-431948565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48821&attempt_id=913a5531-5f90-4030-9bb3-2d0b619aa02c)

Attempted: jackett

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpqcy0wdkakhh3zmfslkm3dpj8nczxvs-jackett-0.10.365/bin
patching script interpreter paths in /nix/store/lpqcy0wdkakhh3zmfslkm3dpj8nczxvs-jackett-0.10.365
/nix/store/lpqcy0wdkakhh3zmfslkm3dpj8nczxvs-jackett-0.10.365/share/jackett-0.10.365/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/lpqcy0wdkakhh3zmfslkm3dpj8nczxvs-jackett-0.10.365
```
