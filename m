From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Fri, 23 Feb 2018 16:30:05 +0000
Message-ID: <34477.c368060747@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-368060747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=bc94eb33-8f63-4505-a128-9a14402a7983)

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin/tput to /nix/store/3jpx6dv36q4qzav7ga8qvrgl1d4k3gfc-ncurses-6.1/bin/tput
rmdir: failed to remove '/nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin/tset to /nix/store/3jpx6dv36q4qzav7ga8qvrgl1d4k3gfc-ncurses-6.1/bin/tset
rmdir: failed to remove '/nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin/captoinfo to /nix/store/3jpx6dv36q4qzav7ga8qvrgl1d4k3gfc-ncurses-6.1/bin/captoinfo
rmdir: failed to remove '/nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin/infotocap to /nix/store/3jpx6dv36q4qzav7ga8qvrgl1d4k3gfc-ncurses-6.1/bin/infotocap
rmdir: failed to remove '/nix/store/8mr33139q4gz3h0lhkn8z4dis2v86cyw-ncurses-6.1-dev/bin': Directory not empty
/nix/store/3jpx6dv36q4qzav7ga8qvrgl1d4k3gfc-ncurses-6.1
```
