From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: disable xterm DM
Date: Thu, 11 Jan 2018 19:22:18 +0000
Message-ID: <33755.r88277532@nixpkgs.nixlore.dev>
In-Reply-To: <33755@nixpkgs.nixlore.dev>
References: <33755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33755#pullrequestreview-88277532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
fetching path ‘/nix/store/njm35d3d0aanw1fi6khhmxsh9mhnfq7x-btrfs-progs-4.14.1’...

*** Downloading ‘https://cache.nixos.community/nar/1flpv3rryrivnpqvhxm394ma4pf111y8d6z7j32arrrm049flm2l.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/njm35d3d0aanw1fi6khhmxsh9mhnfq7x-btrfs-progs-4.14.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   117  100   117    0     0    117      0  0:00:01 --:--:--  0:00:01  2785

100  629k  100  629k    0     0   629k      0  0:00:01 --:--:--  0:00:01  629k

building path(s) ‘/nix/store/0fvpn2305hwbz9gzk3zc805l0s43imgd-Xresources-Xft’
error: a ‘aarch64-linux’ is required to build ‘/nix/store/50jzcfx3gpm7bn6hx4k448x9gjdb74p0-Xresources-Xft.drv’, but I am a ‘x86_64-linux’
```
