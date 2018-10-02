From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.29.0 -> 1.29.1
Date: Tue, 02 Oct 2018 08:52:41 +0000
Message-ID: <47649.c426198644@nixpkgs.nixlore.dev>
In-Reply-To: <47649@nixpkgs.nixlore.dev>
References: <47649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47649#issuecomment-426198644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47649&attempt_id=187ea8de-7fb7-4c1a-a734-ecd578582693)

Attempted: rustc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/71yg017bl9bqpvvixfacyg2nkwqgyiv6-rustc-1.29.1-man
gzipping man pages under /nix/store/71yg017bl9bqpvvixfacyg2nkwqgyiv6-rustc-1.29.1-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/71yg017bl9bqpvvixfacyg2nkwqgyiv6-rustc-1.29.1-man
checking for references to /build in /nix/store/71yg017bl9bqpvvixfacyg2nkwqgyiv6-rustc-1.29.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/amgxg5b07wg2jjrd1hg178y37iwshvxm-rustc-1.29.1-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/amgxg5b07wg2jjrd1hg178y37iwshvxm-rustc-1.29.1-doc
checking for references to /build in /nix/store/amgxg5b07wg2jjrd1hg178y37iwshvxm-rustc-1.29.1-doc...
/nix/store/62him3syh1wkcjjwi21gnxj15lzwv3g3-rustc-1.29.1
```
