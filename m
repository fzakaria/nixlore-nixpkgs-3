From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Fix static build.
Date: Sat, 14 Jul 2018 13:01:21 +0000
Message-ID: <43524.c405022373@nixpkgs.nixlore.dev>
In-Reply-To: <43524@nixpkgs.nixlore.dev>
References: <43524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43524#issuecomment-405022373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43524&attempt_id=f11dfb36-0ec6-472d-918b-6afe4215725d)

Attempted: ncurses

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin/tput to /nix/store/kk0nwckbrh77xmwply9yjcd28yvsj5py-ncurses-6.1/bin/tput
rmdir: failed to remove '/nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin/tset to /nix/store/kk0nwckbrh77xmwply9yjcd28yvsj5py-ncurses-6.1/bin/tset
rmdir: failed to remove '/nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin/captoinfo to /nix/store/kk0nwckbrh77xmwply9yjcd28yvsj5py-ncurses-6.1/bin/captoinfo
rmdir: failed to remove '/nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin/infotocap to /nix/store/kk0nwckbrh77xmwply9yjcd28yvsj5py-ncurses-6.1/bin/infotocap
rmdir: failed to remove '/nix/store/7vp5yq37r8pjwq77ii52cgby9s4ij7jm-ncurses-6.1-dev/bin': Directory not empty
/nix/store/kk0nwckbrh77xmwply9yjcd28yvsj5py-ncurses-6.1
```
