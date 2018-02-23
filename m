From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: Switch over to git branch (GCC7 fix)
Date: Fri, 23 Feb 2018 10:57:27 +0000
Message-ID: <35389.c367977779@nixpkgs.nixlore.dev>
In-Reply-To: <35389@nixpkgs.nixlore.dev>
References: <35389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35389#issuecomment-367977779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35389&attempt_id=d6e3335a-6c61-4577-a2e8-054b409553e5)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2
shrinking /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2/bin/oathtool
shrinking /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2/lib/security/pam_oath.so
shrinking /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2/lib/liboath.so.0.1.3
gzipping man pages under /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2/lib  /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2/bin
patching script interpreter paths in /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2
checking for references to /build in /nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2...
/nix/store/g5rhhczqi6lbrbnvzdxwx33x3qsy9912-oath-toolkit-2.6.2
```
