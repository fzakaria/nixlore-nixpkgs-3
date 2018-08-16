From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add license meta tags
Date: Thu, 16 Aug 2018 10:30:41 +0000
Message-ID: <45077.c413499532@nixpkgs.nixlore.dev>
In-Reply-To: <45077@nixpkgs.nixlore.dev>
References: <45077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45077#issuecomment-413499532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45077&attempt_id=add14673-643e-489f-b5fc-b6971b7310a1)

Attempted: backintime-common, cron

The following builds were skipped because they don't evaluate on x86_64-linux: backintime, backintime-qt4

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3kd08bis891d12pxycc7yzzxvfwk4y06-backintime-common-1.1.24
gzipping man pages under /nix/store/3kd08bis891d12pxycc7yzzxvfwk4y06-backintime-common-1.1.24/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3kd08bis891d12pxycc7yzzxvfwk4y06-backintime-common-1.1.24/bin
patching script interpreter paths in /nix/store/3kd08bis891d12pxycc7yzzxvfwk4y06-backintime-common-1.1.24
/nix/store/3kd08bis891d12pxycc7yzzxvfwk4y06-backintime-common-1.1.24/bin/backintime-askpass: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/3kd08bis891d12pxycc7yzzxvfwk4y06-backintime-common-1.1.24/bin/.backintime-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3kd08bis891d12pxycc7yzzxvfwk4y06-backintime-common-1.1.24...
/nix/store/3kd08bis891d12pxycc7yzzxvfwk4y06-backintime-common-1.1.24
/nix/store/5d0njyr5pyqb4d424axh34rlxppjn91k-cron-4.1
```
