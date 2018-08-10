From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass-keeagent: 0.8.1 -> 0.10.1
Date: Fri, 10 Aug 2018 12:36:57 +0000
Message-ID: <44855.c412069551@nixpkgs.nixlore.dev>
In-Reply-To: <44855@nixpkgs.nixlore.dev>
References: <44855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44855#issuecomment-412069551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44855&attempt_id=90a69ee9-18ed-41b2-963e-892abb57d9a1)

Attempted: keepass-keeagent

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s501z1pjgcqvqqhj7vgib4l8pvb07fih-keeagent-0.10.1
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s501z1pjgcqvqqhj7vgib4l8pvb07fih-keeagent-0.10.1/lib
patching script interpreter paths in /nix/store/s501z1pjgcqvqqhj7vgib4l8pvb07fih-keeagent-0.10.1
checking for references to /build in /nix/store/s501z1pjgcqvqqhj7vgib4l8pvb07fih-keeagent-0.10.1...
building '/nix/store/bdq7kw1b8w0grn9c2pxxym91162v3w42-keeagent-0.10.1.drv'...
created 62 symlinks in user environment
/nix/store/q12g1dgvx2dd90grfrj7r81j1bchywy8-keeagent-0.10.1
```
