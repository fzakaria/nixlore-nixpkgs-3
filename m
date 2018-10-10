From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 6.0.4 -> 6.1.0
Date: Wed, 10 Oct 2018 20:27:17 +0000
Message-ID: <48130.c428718960@nixpkgs.nixlore.dev>
In-Reply-To: <48130@nixpkgs.nixlore.dev>
References: <48130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48130#issuecomment-428718960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48130&attempt_id=dfa9567a-c4ea-4ee8-a264-004dad9f595d)

Attempted: powershell

Partial log (click to expand)
```
  libstdc++.so.6 -> found: /nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/3kbxi1qpgj1hbisiz3jxnh5mngvh2r6m-powershell-6.1.0/share/powershell/libhostfxr.so
  libstdc++.so.6 -> found: /nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/3kbxi1qpgj1hbisiz3jxnh5mngvh2r6m-powershell-6.1.0/share/powershell/libsos.so
  libmscordaccore.so -> found: /nix/store/3kbxi1qpgj1hbisiz3jxnh5mngvh2r6m-powershell-6.1.0/share/powershell/libmscordaccore.so
  libstdc++.so.6 -> found: /nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/3kbxi1qpgj1hbisiz3jxnh5mngvh2r6m-powershell-6.1.0/share/powershell:/nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib/lib
/nix/store/3kbxi1qpgj1hbisiz3jxnh5mngvh2r6m-powershell-6.1.0
```
