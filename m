From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Tue, 20 Feb 2018 20:42:41 +0000
Message-ID: <34477.c367112429@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-367112429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=892deefd-377f-43cc-afbb-d5b656e1f72b)

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin/tput to /nix/store/4fng1kpca482m5jq2wbznahj1yypvyb1-ncurses-6.1/bin/tput
rmdir: failed to remove '/nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin/tset to /nix/store/4fng1kpca482m5jq2wbznahj1yypvyb1-ncurses-6.1/bin/tset
rmdir: failed to remove '/nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin/captoinfo to /nix/store/4fng1kpca482m5jq2wbznahj1yypvyb1-ncurses-6.1/bin/captoinfo
rmdir: failed to remove '/nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin/infotocap to /nix/store/4fng1kpca482m5jq2wbznahj1yypvyb1-ncurses-6.1/bin/infotocap
rmdir: failed to remove '/nix/store/ibb9y4ypw9xprs221r2bighkiq96j439-ncurses-6.1-dev/bin': Directory not empty
/nix/store/4fng1kpca482m5jq2wbznahj1yypvyb1-ncurses-6.1
```
