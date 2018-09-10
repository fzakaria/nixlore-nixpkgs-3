From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earlyoom: fix version number
Date: Mon, 10 Sep 2018 12:21:01 +0000
Message-ID: <46481.c419893184@nixpkgs.nixlore.dev>
In-Reply-To: <46481@nixpkgs.nixlore.dev>
References: <46481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46481#issuecomment-419893184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46481&attempt_id=299f2316-560e-4301-9a76-61c2d71e975d)

Attempted: earlyoom

Partial log (click to expand)
```
  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gcp7srpzxfzljdyjh1fyg218ysgw3lfg-earlyoom-0.11
shrinking /nix/store/gcp7srpzxfzljdyjh1fyg218ysgw3lfg-earlyoom-0.11/bin/earlyoom
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gcp7srpzxfzljdyjh1fyg218ysgw3lfg-earlyoom-0.11/bin
patching script interpreter paths in /nix/store/gcp7srpzxfzljdyjh1fyg218ysgw3lfg-earlyoom-0.11
checking for references to /build in /nix/store/gcp7srpzxfzljdyjh1fyg218ysgw3lfg-earlyoom-0.11...
/nix/store/gcp7srpzxfzljdyjh1fyg218ysgw3lfg-earlyoom-0.11
```
