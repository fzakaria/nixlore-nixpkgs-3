From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 7.0.0 -> 7.1.0
Date: Tue, 21 Aug 2018 08:28:11 +0000
Message-ID: <45422.c414594131@nixpkgs.nixlore.dev>
In-Reply-To: <45422@nixpkgs.nixlore.dev>
References: <45422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45422#issuecomment-414594131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45422&attempt_id=65fa6a48-6bb3-4219-ad57-2d512201e0c5)

Attempted: fd

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0/man to /nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0
shrinking /nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0/bin/fd
gzipping man pages under /nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0/bin
patching script interpreter paths in /nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0
checking for references to /build in /nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0...
/nix/store/s47aa5bqij139zdzsh6ad156l2a3fnls-fd-7.1.0
```
