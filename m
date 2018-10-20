From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl updated, tested on nixos x86_64
Date: Sat, 20 Oct 2018 23:46:05 +0000
Message-ID: <48763.c431626694@nixpkgs.nixlore.dev>
In-Reply-To: <48763@nixpkgs.nixlore.dev>
References: <48763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48763#issuecomment-431626694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48763&attempt_id=45ac285c-7bc3-4498-9200-46efae049416)

Attempted: maxima

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0
gzipping man pages under /nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0/lib  /nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0/libexec  /nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0
/nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ac42wsrka9bjgkwr4vqxz2m7n6p16817-maxima-5.41.0...
```
