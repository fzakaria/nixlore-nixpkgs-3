From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-shell: 0.9.4 -> 0.9.6.6
Date: Wed, 28 Feb 2018 04:51:14 +0000
Message-ID: <36064.c369120990@nixpkgs.nixlore.dev>
In-Reply-To: <36064@nixpkgs.nixlore.dev>
References: <36064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36064#issuecomment-369120990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36064&attempt_id=9d1dab53-4b9e-4ef3-b553-0ecaf61604ba)

Partial log (click to expand)
```
gzipping man pages under /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0/lib  /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0/bin 
patching script interpreter paths in /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0
checking for references to /tmp/nix-build-mpv-0.27.0.drv-0 in /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0...
building path(s) ‘/nix/store/a9bjdm77rk33n1qxi14msniyw98gwn07-translate-shell-0.9.6.6’
building
installing
postFixup
/nix/store/a9bjdm77rk33n1qxi14msniyw98gwn07-translate-shell-0.9.6.6
```
