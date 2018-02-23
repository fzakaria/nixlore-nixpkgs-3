From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Fri, 23 Feb 2018 16:29:51 +0000
Message-ID: <34477.c368060677@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-368060677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=60bb073d-6013-48dd-9432-352a809f516f)

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin/tput to /nix/store/s3iamcqh1mamlpz5af9zxr739kkpw117-ncurses-6.1/bin/tput
rmdir: failed to remove '/nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin/tset to /nix/store/s3iamcqh1mamlpz5af9zxr739kkpw117-ncurses-6.1/bin/tset
rmdir: failed to remove '/nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin/captoinfo to /nix/store/s3iamcqh1mamlpz5af9zxr739kkpw117-ncurses-6.1/bin/captoinfo
rmdir: failed to remove '/nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin/infotocap to /nix/store/s3iamcqh1mamlpz5af9zxr739kkpw117-ncurses-6.1/bin/infotocap
rmdir: failed to remove '/nix/store/bvizlynzc03nwsbybnrm4bfbnnpzdn2x-ncurses-6.1-dev/bin': Directory not empty
/nix/store/s3iamcqh1mamlpz5af9zxr739kkpw117-ncurses-6.1
```
