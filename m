From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Thu, 25 Oct 2018 07:35:45 +0000
Message-ID: <48927.c432946099@nixpkgs.nixlore.dev>
In-Reply-To: <48927@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#issuecomment-432946099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48927&attempt_id=505c60d0-2929-4fec-b8e4-c00050ae6012)

Attempted: signify

Partial log (click to expand)
```
install -m 644 -t /nix/store/yapwszlh4fi4li48mxmmjkwzfs05x4v5-signify-24/share/man/man1 signify.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yapwszlh4fi4li48mxmmjkwzfs05x4v5-signify-24
shrinking /nix/store/yapwszlh4fi4li48mxmmjkwzfs05x4v5-signify-24/bin/signify
gzipping man pages under /nix/store/yapwszlh4fi4li48mxmmjkwzfs05x4v5-signify-24/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yapwszlh4fi4li48mxmmjkwzfs05x4v5-signify-24/bin
patching script interpreter paths in /nix/store/yapwszlh4fi4li48mxmmjkwzfs05x4v5-signify-24
checking for references to /build in /nix/store/yapwszlh4fi4li48mxmmjkwzfs05x4v5-signify-24...
/nix/store/yapwszlh4fi4li48mxmmjkwzfs05x4v5-signify-24
```
