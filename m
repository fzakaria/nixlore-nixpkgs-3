From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: remove obsolete dependencies
Date: Wed, 31 Oct 2018 20:22:58 +0000
Message-ID: <49536.c434834420@nixpkgs.nixlore.dev>
In-Reply-To: <49536@nixpkgs.nixlore.dev>
References: <49536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49536#issuecomment-434834420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49536&attempt_id=9ca5c118-ea50-460a-b50d-dfaa9d224a88)

Attempted: hugo

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3pn8yhqmj8jicrf9ng0ww9qyyc0260bk-hugo-0.50-bin
shrinking /nix/store/3pn8yhqmj8jicrf9ng0ww9qyyc0260bk-hugo-0.50-bin/bin/hugo
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3pn8yhqmj8jicrf9ng0ww9qyyc0260bk-hugo-0.50-bin/bin
patching script interpreter paths in /nix/store/3pn8yhqmj8jicrf9ng0ww9qyyc0260bk-hugo-0.50-bin
checking for references to /build in /nix/store/3pn8yhqmj8jicrf9ng0ww9qyyc0260bk-hugo-0.50-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/3pn8yhqmj8jicrf9ng0ww9qyyc0260bk-hugo-0.50-bin
```
