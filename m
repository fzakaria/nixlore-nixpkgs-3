From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdupes: 1.10.2 -> 1.10.4
Date: Fri, 21 Sep 2018 19:06:12 +0000
Message-ID: <47040.c423641140@nixpkgs.nixlore.dev>
In-Reply-To: <47040@nixpkgs.nixlore.dev>
References: <47040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47040#issuecomment-423641140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47040&attempt_id=70c995b1-fe69-45a6-8857-b85078aabda0)

Attempted: jdupes

Partial log (click to expand)
```
test -e /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4/bin || mkdir -p /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4/bin
test -e /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4/share/man/man1 || mkdir -p /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4/share/man/man1
install  -m 0755        jdupes   /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4/bin/jdupes
install  -m 0644                jdupes.1 /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4/share/man/man1/jdupes.1
post-installation fixup
gzipping man pages under /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4/bin
patching script interpreter paths in /nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4
/nix/store/i3v984ywwp4xal0r746sqz6lyf81kzvk-jdupes-1.10.4
```
