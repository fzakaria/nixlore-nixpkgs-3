From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 1.0.3 -> 1.2.6
Date: Sun, 25 Nov 2018 21:47:10 +0000
Message-ID: <51046.c441476618@nixpkgs.nixlore.dev>
In-Reply-To: <51046@nixpkgs.nixlore.dev>
References: <51046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51046#issuecomment-441476618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51046&attempt_id=fe1fbabd-2de7-41c7-b90f-2c7de19e1a3d)

Attempted: vale

Partial log (click to expand)
```
shrinking /nix/store/4cih5lvgqxkqcwdlqchawgx65v2gfdvk-vale-1.2.6-bin/bin/vale
cannot find section .dynamic
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4cih5lvgqxkqcwdlqchawgx65v2gfdvk-vale-1.2.6-bin/bin
patching script interpreter paths in /nix/store/4cih5lvgqxkqcwdlqchawgx65v2gfdvk-vale-1.2.6-bin
checking for references to /build in /nix/store/4cih5lvgqxkqcwdlqchawgx65v2gfdvk-vale-1.2.6-bin...
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/4cih5lvgqxkqcwdlqchawgx65v2gfdvk-vale-1.2.6-bin
```
