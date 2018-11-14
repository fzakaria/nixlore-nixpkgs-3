From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.1 -> 6.1-20181027
Date: Wed, 14 Nov 2018 21:25:57 +0000
Message-ID: <49859.c438824363@nixpkgs.nixlore.dev>
In-Reply-To: <49859@nixpkgs.nixlore.dev>
References: <49859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49859#issuecomment-438824363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49859&attempt_id=00f98f05-aa8f-49a2-aa17-4e95a0479b1e)

Attempted: ncurses

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin': Directory not empty
Moving /nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin/tput to /nix/store/nj16bxng8qp3pihhkzlb65g4j8zb3di5-ncurses-6.1-20181027/bin/tput
rmdir: failed to remove '/nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin': Directory not empty
Moving /nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin/tset to /nix/store/nj16bxng8qp3pihhkzlb65g4j8zb3di5-ncurses-6.1-20181027/bin/tset
rmdir: failed to remove '/nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin': Directory not empty
Moving /nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin/captoinfo to /nix/store/nj16bxng8qp3pihhkzlb65g4j8zb3di5-ncurses-6.1-20181027/bin/captoinfo
rmdir: failed to remove '/nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin': Directory not empty
Moving /nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin/infotocap to /nix/store/nj16bxng8qp3pihhkzlb65g4j8zb3di5-ncurses-6.1-20181027/bin/infotocap
rmdir: failed to remove '/nix/store/6dcrhriljs6ipk6vv62xl38221yl3b2v-ncurses-6.1-20181027-dev/bin': Directory not empty
/nix/store/nj16bxng8qp3pihhkzlb65g4j8zb3di5-ncurses-6.1-20181027
```
