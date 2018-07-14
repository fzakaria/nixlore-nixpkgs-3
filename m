From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Fix static build.
Date: Sat, 14 Jul 2018 12:59:36 +0000
Message-ID: <43524.c405022248@nixpkgs.nixlore.dev>
In-Reply-To: <43524@nixpkgs.nixlore.dev>
References: <43524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43524#issuecomment-405022248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43524&attempt_id=d0fac0ae-447b-46e0-9c41-b2913680d761)

Attempted: ncurses

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin/tput to /nix/store/4mmpv0cp9k5cn8zjbz3zs0lfpr3crzsx-ncurses-6.1/bin/tput
rmdir: failed to remove '/nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin/tset to /nix/store/4mmpv0cp9k5cn8zjbz3zs0lfpr3crzsx-ncurses-6.1/bin/tset
rmdir: failed to remove '/nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin/captoinfo to /nix/store/4mmpv0cp9k5cn8zjbz3zs0lfpr3crzsx-ncurses-6.1/bin/captoinfo
rmdir: failed to remove '/nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin/infotocap to /nix/store/4mmpv0cp9k5cn8zjbz3zs0lfpr3crzsx-ncurses-6.1/bin/infotocap
rmdir: failed to remove '/nix/store/bf4ikgi8aal7wfcaizvycxaikyvy9xnx-ncurses-6.1-dev/bin': Directory not empty
/nix/store/4mmpv0cp9k5cn8zjbz3zs0lfpr3crzsx-ncurses-6.1
```
