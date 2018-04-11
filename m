From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asunder: 2.9.2 -> 2.9.3
Date: Wed, 11 Apr 2018 10:25:49 +0000
Message-ID: <38750.c380404185@nixpkgs.nixlore.dev>
In-Reply-To: <38750@nixpkgs.nixlore.dev>
References: <38750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38750#issuecomment-380404185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38750&attempt_id=b1acffc3-e3f3-4bad-a5f2-c0dc2b5eeaea)

Attempted: asunder

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-asunder-2.9.3.drv-0/asunder-2.9.3'
make[1]: Leaving directory '/tmp/nix-build-asunder-2.9.3.drv-0/asunder-2.9.3'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/maiwh6l7wa8gyjhx1zlg8l8xwrczszr7-asunder-2.9.3
shrinking /nix/store/maiwh6l7wa8gyjhx1zlg8l8xwrczszr7-asunder-2.9.3/bin/.asunder-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/maiwh6l7wa8gyjhx1zlg8l8xwrczszr7-asunder-2.9.3/bin
patching script interpreter paths in /nix/store/maiwh6l7wa8gyjhx1zlg8l8xwrczszr7-asunder-2.9.3
checking for references to /tmp/nix-build-asunder-2.9.3.drv-0 in /nix/store/maiwh6l7wa8gyjhx1zlg8l8xwrczszr7-asunder-2.9.3...
```
