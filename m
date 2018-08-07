From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animbar: init at 1.2
Date: Tue, 07 Aug 2018 20:43:40 +0000
Message-ID: <44608.c411195748@nixpkgs.nixlore.dev>
In-Reply-To: <44608@nixpkgs.nixlore.dev>
References: <44608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44608#issuecomment-411195748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44608&attempt_id=0d451dd0-80a5-4b92-919d-e7c74afcfb76)

Attempted: animbar

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mf3vxy34fll3ng4c8kxdyg992has6wx4-animbar-1.2
shrinking /nix/store/mf3vxy34fll3ng4c8kxdyg992has6wx4-animbar-1.2/bin/animbar
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mf3vxy34fll3ng4c8kxdyg992has6wx4-animbar-1.2/bin
patching script interpreter paths in /nix/store/mf3vxy34fll3ng4c8kxdyg992has6wx4-animbar-1.2
checking for references to /build in /nix/store/mf3vxy34fll3ng4c8kxdyg992has6wx4-animbar-1.2...
/nix/store/mf3vxy34fll3ng4c8kxdyg992has6wx4-animbar-1.2
```
