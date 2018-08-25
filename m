From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk10: add darwin support
Date: Sat, 25 Aug 2018 16:06:00 +0000
Message-ID: <45575.c415979260@nixpkgs.nixlore.dev>
In-Reply-To: <45575@nixpkgs.nixlore.dev>
References: <45575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45575#issuecomment-415979260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45575&attempt_id=35fa90e4-6c8a-4d05-8bd6-98106b63fd1f)

Attempted: openjdk10

Partial log (click to expand)
```
  inflating: ZuluJCEPolicies/DISCLAIMER
  inflating: ZuluJCEPolicies/local_policy.jar
  inflating: ZuluJCEPolicies/US_export_policy.jar
post-installation fixup
moving /nix/store/5milax90x403x9hk5w0xp1jy7j02p2xq-zulu10.1+11-jdk10/man to /nix/store/5milax90x403x9hk5w0xp1jy7j02p2xq-zulu10.1+11-jdk10/share/man
gzipping man pages under /nix/store/5milax90x403x9hk5w0xp1jy7j02p2xq-zulu10.1+11-jdk10/share/man/
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5milax90x403x9hk5w0xp1jy7j02p2xq-zulu10.1+11-jdk10/lib  /nix/store/5milax90x403x9hk5w0xp1jy7j02p2xq-zulu10.1+11-jdk10/bin
patching script interpreter paths in /nix/store/5milax90x403x9hk5w0xp1jy7j02p2xq-zulu10.1+11-jdk10
/nix/store/5milax90x403x9hk5w0xp1jy7j02p2xq-zulu10.1+11-jdk10
```
