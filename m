From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tevent: 0.9.35 -> 0.9.36
Date: Thu, 15 Mar 2018 16:39:44 +0000
Message-ID: <37121.c373442116@nixpkgs.nixlore.dev>
In-Reply-To: <37121@nixpkgs.nixlore.dev>
References: <37121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37121#issuecomment-373442116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37121&attempt_id=d2b18aca-d45b-4e76-a2c8-78187472c610)

Attempted: tevent

Partial log (click to expand)
```
'install' finished successfully (0.428s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6bqs8b2x2q1f8lxnkh11n1272agnaj5y-tevent-0.9.36
shrinking /nix/store/6bqs8b2x2q1f8lxnkh11n1272agnaj5y-tevent-0.9.36/lib/python2.7/site-packages/_tevent.so
shrinking /nix/store/6bqs8b2x2q1f8lxnkh11n1272agnaj5y-tevent-0.9.36/lib/libtevent.so.0.9.36
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bqs8b2x2q1f8lxnkh11n1272agnaj5y-tevent-0.9.36/lib
patching script interpreter paths in /nix/store/6bqs8b2x2q1f8lxnkh11n1272agnaj5y-tevent-0.9.36
checking for references to /build in /nix/store/6bqs8b2x2q1f8lxnkh11n1272agnaj5y-tevent-0.9.36...
/nix/store/6bqs8b2x2q1f8lxnkh11n1272agnaj5y-tevent-0.9.36
```
