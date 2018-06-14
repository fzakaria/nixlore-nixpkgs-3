From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.1 -> 1.16.2
Date: Thu, 14 Jun 2018 05:04:47 +0000
Message-ID: <41963.c397171594@nixpkgs.nixlore.dev>
In-Reply-To: <41963@nixpkgs.nixlore.dev>
References: <41963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41963#issuecomment-397171594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41963&attempt_id=995f2de9-2002-4608-b38c-94350e66bfe6)

Attempted: sssd

Partial log (click to expand)
```
shrinking /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/lib/libipa_hbac.so.0.1.0
gzipping man pages under /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/lib  /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/libexec  /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/bin  /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/sbin
patching script interpreter paths in /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2
/nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/sbin/sss_obfuscate: interpreter directive changed from "/usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
/nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/sbin/sss_debuglevel: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2...
moving /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/sbin/* to /nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2/bin
/nix/store/3w4wyf6p4gz3v7nx1amf301f48l9z2gq-sssd-1.16.2
```
