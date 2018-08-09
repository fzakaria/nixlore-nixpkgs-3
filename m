From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromedriver: 2.40 -> 2.41
Date: Thu, 09 Aug 2018 01:59:40 +0000
Message-ID: <44793.c411612654@nixpkgs.nixlore.dev>
In-Reply-To: <44793@nixpkgs.nixlore.dev>
References: <44793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44793#issuecomment-411612654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44793&attempt_id=bdc794d2-a70d-4c45-a316-8a9ca2745ce4)

Attempted: chromedriver

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/39bn1x07w2zadz56k7y2kwxqs5pb3v9i-chromedriver-2.41
shrinking /nix/store/39bn1x07w2zadz56k7y2kwxqs5pb3v9i-chromedriver-2.41/bin/.chromedriver-wrapped
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/39bn1x07w2zadz56k7y2kwxqs5pb3v9i-chromedriver-2.41/bin
patching script interpreter paths in /nix/store/39bn1x07w2zadz56k7y2kwxqs5pb3v9i-chromedriver-2.41
checking for references to /build in /nix/store/39bn1x07w2zadz56k7y2kwxqs5pb3v9i-chromedriver-2.41...
/nix/store/39bn1x07w2zadz56k7y2kwxqs5pb3v9i-chromedriver-2.41
```
