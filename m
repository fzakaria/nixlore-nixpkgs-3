From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add test
Date: Tue, 02 Jan 2018 08:20:35 +0000
Message-ID: <33315.r86092940@nixpkgs.nixlore.dev>
In-Reply-To: <33315@nixpkgs.nixlore.dev>
References: <33315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33315#pullrequestreview-86092940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
building path(s) ‘/nix/store/rf0mrp2hrp2pzikqhzdqxpq483d9qpkw-append-initrd-secrets’
fetching path ‘/nix/store/b0gdv17dgjz20dnk6sxvxj8jai63zv7a-btrfs-progs-4.14’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/0pna9z9zg8qjdrxpvi6d6vwzy4ibl6l5d6i21izsns9aqa36l5ky.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/b0gdv17dgjz20dnk6sxvxj8jai63zv7a-btrfs-progs-4.14’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  725k  100  725k    0     0   725k      0  0:00:01 --:--:--  0:00:01 4096k

building path(s) ‘/nix/store/ak91ifdh7dj5l1414icds7a6y11qbjlb-append-initrd-secrets’
error: a ‘aarch64-linux’ is required to build ‘/nix/store/rbg3lfysljzj8nmaszm56dg03lv6lxg7-append-initrd-secrets.drv’, but I am a ‘x86_64-linux’
```
