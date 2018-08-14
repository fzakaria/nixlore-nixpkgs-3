From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darktable: Fix compilation on macOS
Date: Tue, 14 Aug 2018 21:25:30 +0000
Message-ID: <44922.c413021455@nixpkgs.nixlore.dev>
In-Reply-To: <44922@nixpkgs.nixlore.dev>
References: <44922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44922#issuecomment-413021455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44922&attempt_id=8903d486-001a-4237-8d6a-e90095ed4ffb)

Attempted: darktable

Partial log (click to expand)
```
shrinking /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4/bin/.darktable-rs-identify-wrapped
shrinking /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4/bin/.darktable-chart-wrapped
shrinking /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4/bin/.darktable-cmstest-wrapped
shrinking /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4/bin/.darktable-generate-cache-wrapped
shrinking /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4/bin/.darktable-wrapped
gzipping man pages under /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4/lib  /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4/bin
patching script interpreter paths in /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4
checking for references to /build in /nix/store/v3yycn6r154swzffk3dwxfdibxjwmf9j-darktable-2.4.4...
```
