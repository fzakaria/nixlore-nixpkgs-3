From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowman: 0.1.2 -> 0.1.3
Date: Sat, 20 Oct 2018 02:13:34 +0000
Message-ID: <48730.c431540739@nixpkgs.nixlore.dev>
In-Reply-To: <48730@nixpkgs.nixlore.dev>
References: <48730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48730#issuecomment-431540739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48730&attempt_id=31e985e3-1112-4794-8aab-7eebc59aa891)

Attempted: snowman

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rd0zy016bh8w37bajmyx9isgsmqirsfj-snowman-0.1.3
shrinking /nix/store/rd0zy016bh8w37bajmyx9isgsmqirsfj-snowman-0.1.3/bin/nocode
shrinking /nix/store/rd0zy016bh8w37bajmyx9isgsmqirsfj-snowman-0.1.3/bin/snowman
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rd0zy016bh8w37bajmyx9isgsmqirsfj-snowman-0.1.3/bin
patching script interpreter paths in /nix/store/rd0zy016bh8w37bajmyx9isgsmqirsfj-snowman-0.1.3
checking for references to /build in /nix/store/rd0zy016bh8w37bajmyx9isgsmqirsfj-snowman-0.1.3...
postPatchMkspecs
/nix/store/rd0zy016bh8w37bajmyx9isgsmqirsfj-snowman-0.1.3
```
