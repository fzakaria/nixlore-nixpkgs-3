From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Fri, 15 Dec 2017 17:41:02 +0000
Message-ID: <32651.r83877036@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#pullrequestreview-83877036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
builder for ‘/nix/store/8wz4nydrrg3cdfvwv5x2lagmh0gvlg5g-solvespace-b1d87bf.drv’ failed with exit code 1
fetching path ‘/nix/store/0mqn6p12ak8la9d9xdzklvfkn3fm9ald-hook’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/04kgww42xz4djgn4ffpf7yh2fsdxx2ssy06hp9wx9fmca0q2f6az.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/0mqn6p12ak8la9d9xdzklvfkn3fm9ald-hook’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1048  100  1048    0     0   1048      0  0:00:01 --:--:--  0:00:01 14356

cannot build derivation ‘/nix/store/7nvvzqmkg78kbml0gfmqdc1qigldwh0z-solvespace-2.x.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7nvvzqmkg78kbml0gfmqdc1qigldwh0z-solvespace-2.x.drv’ failed
```
