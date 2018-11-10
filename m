From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkSSLCert: 1.73.0 -> 1.76.0
Date: Sat, 10 Nov 2018 08:20:52 +0000
Message-ID: <50146.c437567408@nixpkgs.nixlore.dev>
In-Reply-To: <50146@nixpkgs.nixlore.dev>
References: <50146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50146#issuecomment-437567408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50146&attempt_id=af0044ff-d0f2-4ed3-bed3-b2985e4e1c3b)

Attempted: checkSSLCert

Partial log (click to expand)
```
install -m 644 check_ssl_cert.1 /nix/store/9gz5c1dgxzznrjndnqkia57k2vcksr7c-check_ssl_cert-1.76.0/share/man/man1/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9gz5c1dgxzznrjndnqkia57k2vcksr7c-check_ssl_cert-1.76.0
gzipping man pages under /nix/store/9gz5c1dgxzznrjndnqkia57k2vcksr7c-check_ssl_cert-1.76.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9gz5c1dgxzznrjndnqkia57k2vcksr7c-check_ssl_cert-1.76.0/bin
patching script interpreter paths in /nix/store/9gz5c1dgxzznrjndnqkia57k2vcksr7c-check_ssl_cert-1.76.0
/nix/store/9gz5c1dgxzznrjndnqkia57k2vcksr7c-check_ssl_cert-1.76.0/bin/.check_ssl_cert-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9gz5c1dgxzznrjndnqkia57k2vcksr7c-check_ssl_cert-1.76.0...
/nix/store/9gz5c1dgxzznrjndnqkia57k2vcksr7c-check_ssl_cert-1.76.0
```
