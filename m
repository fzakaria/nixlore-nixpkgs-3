From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhull: 2012.1 -> 2016.1
Date: Wed, 08 Aug 2018 23:23:45 +0000
Message-ID: <44773.c411585329@nixpkgs.nixlore.dev>
In-Reply-To: <44773@nixpkgs.nixlore.dev>
References: <44773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44773#issuecomment-411585329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44773&attempt_id=ac3511ff-13d0-47d8-96d7-ddaf6eb43400)

Attempted: qhull

Partial log (click to expand)
```
shrinking /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1/bin/qhull
shrinking /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1/bin/qhalf
shrinking /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1/lib/libqhull_p.so.7.2.0
shrinking /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1/lib/libqhull.so.7.2.0
shrinking /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1/lib/libqhull_r.so.7.2.0
gzipping man pages under /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1/lib  /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1/bin 
patching script interpreter paths in /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1
checking for references to /tmp/nix-build-qhull-2016.1.drv-0 in /nix/store/i9xknrwssw62zq3psw2x6jrc7fqsmbn7-qhull-2016.1...
```
