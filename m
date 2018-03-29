From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: 1.13.4 -> 1.14.3
Date: Thu, 29 Mar 2018 22:20:10 +0000
Message-ID: <38078.c377390052@nixpkgs.nixlore.dev>
In-Reply-To: <38078@nixpkgs.nixlore.dev>
References: <38078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38078#issuecomment-377390052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38078&attempt_id=63675202-e85e-4729-ad5c-ee07d9639f83)

Attempted: mandoc

Partial log (click to expand)
```
install -m 0444 makewhatis.8 \
        /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3/man/man8/makewhatis.8
post-installation fixup
moving /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3/man to /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3/share/man
gzipping man pages under /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3/bin  /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3/sbin
patching script interpreter paths in /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3
moving /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3/sbin/* to /nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3/bin
/nix/store/3a6xsprx6mqdbcbpccfdp1c0lfivkgbh-mandoc-1.14.3
```
