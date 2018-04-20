From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.6.1 -> 1.7.0
Date: Fri, 20 Apr 2018 09:16:17 +0000
Message-ID: <39210.c383037363@nixpkgs.nixlore.dev>
In-Reply-To: <39210@nixpkgs.nixlore.dev>
References: <39210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39210#issuecomment-383037363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39210&attempt_id=729277df-1e53-4a66-8cf4-cdfef60ac07e)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0/bin/dhtscanner
shrinking /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0/bin/dhtchat
shrinking /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0/bin/dhtnode
shrinking /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0/lib  /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0/bin
patching script interpreter paths in /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0
checking for references to /build in /nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0...
/nix/store/pjac08m3shgi8ms4cb2329lyly7z2m18-opendht-1.7.0
```
