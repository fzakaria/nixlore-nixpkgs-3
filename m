From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.31.1 -> 3.31.2
Date: Mon, 26 Nov 2018 19:54:21 +0000
Message-ID: <51074.c441775463@nixpkgs.nixlore.dev>
In-Reply-To: <51074@nixpkgs.nixlore.dev>
References: <51074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51074#issuecomment-441775463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51074&attempt_id=523f3592-f53f-4e00-b846-140e54d2a2df)

Attempted: mopidy-iris

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/rsrr2vjbsbp4lfd4i3rz6fkw9nd2cxan-Mopidy-Iris-3.31.2
/nix/store/rsrr2vjbsbp4lfd4i3rz6fkw9nd2cxan-Mopidy-Iris-3.31.2/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/rsrr2vjbsbp4lfd4i3rz6fkw9nd2cxan-Mopidy-Iris-3.31.2...
Found duplicated packages in closure for dependency 'tornado':
  tornado 4.5.3 (/nix/store/128iihgrjqlqgjday6kq3hhbn4a9lhax-python2.7-tornado-4.5.3/lib/python2.7/site-packages)
  tornado 5.1 (/nix/store/6nf980qymn2dhmzk5w3xgxfgxliwl849-python2.7-tornado-5.1/lib/python2.7/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
builder for '/nix/store/3cv5whwp3dwm7j37c8iwxy3hcbbhvwms-Mopidy-Iris-3.31.2.drv' failed with exit code 1
error: build of '/nix/store/3cv5whwp3dwm7j37c8iwxy3hcbbhvwms-Mopidy-Iris-3.31.2.drv' failed
```
