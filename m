From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Python: interpreter changes and package updates
Date: Mon, 28 May 2018 12:32:39 +0000
Message-ID: <41177.c392515035@nixpkgs.nixlore.dev>
In-Reply-To: <41177@nixpkgs.nixlore.dev>
References: <41177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41177#issuecomment-392515035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41177&attempt_id=29ba5f22-81b8-492a-8abc-55f9392f6515)

Attempted: busybox, python

Partial log (click to expand)
```
--------------------------------------------------

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/prx9hccshs6cz9n92fpzh8gsnfimckbf-busybox-1.28.4
shrinking /nix/store/prx9hccshs6cz9n92fpzh8gsnfimckbf-busybox-1.28.4/bin/busybox
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/prx9hccshs6cz9n92fpzh8gsnfimckbf-busybox-1.28.4/bin  /nix/store/prx9hccshs6cz9n92fpzh8gsnfimckbf-busybox-1.28.4/sbin
patching script interpreter paths in /nix/store/prx9hccshs6cz9n92fpzh8gsnfimckbf-busybox-1.28.4
checking for references to /build in /nix/store/prx9hccshs6cz9n92fpzh8gsnfimckbf-busybox-1.28.4...
moving /nix/store/prx9hccshs6cz9n92fpzh8gsnfimckbf-busybox-1.28.4/sbin/* to /nix/store/prx9hccshs6cz9n92fpzh8gsnfimckbf-busybox-1.28.4/bin
```
