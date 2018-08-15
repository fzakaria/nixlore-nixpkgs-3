From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Wed, 15 Aug 2018 20:14:36 +0000
Message-ID: <45082.c413321302@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413321302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45082&attempt_id=31818f10-2477-4b47-be05-7fb2684c6bf7)

Attempted: openssl_1_0_2, openssl_1_1_0

Partial log (click to expand)
```
checking for references to /build in /nix/store/8bz4l2xr7pl221iwv4rfc7pczyrzrzbz-openssl-1.1.0i...
shrinking RPATHs of ELF executables and libraries in /nix/store/fd9vg35wbqb214jjygph63pkrfgalhl8-openssl-1.1.0i-man
gzipping man pages under /nix/store/fd9vg35wbqb214jjygph63pkrfgalhl8-openssl-1.1.0i-man/share/man/
patching script interpreter paths in /nix/store/fd9vg35wbqb214jjygph63pkrfgalhl8-openssl-1.1.0i-man
checking for references to /build in /nix/store/fd9vg35wbqb214jjygph63pkrfgalhl8-openssl-1.1.0i-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/b05yy4f1lik482z5411lfisbcw43bz6k-openssl-1.1.0i-debug
patching script interpreter paths in /nix/store/b05yy4f1lik482z5411lfisbcw43bz6k-openssl-1.1.0i-debug
checking for references to /build in /nix/store/b05yy4f1lik482z5411lfisbcw43bz6k-openssl-1.1.0i-debug...
/nix/store/3wmhxc5wfcqrsh1q1yvwkf20bhwrg923-openssl-1.0.2p-bin
/nix/store/pybhczdbj9m9g82nwdrbbg87qrzwplh8-openssl-1.1.0i-bin
```
