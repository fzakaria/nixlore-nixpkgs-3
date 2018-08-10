From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: avoid a warning on Darwin
Date: Fri, 10 Aug 2018 16:10:04 +0000
Message-ID: <44875.c412130250@nixpkgs.nixlore.dev>
In-Reply-To: <44875@nixpkgs.nixlore.dev>
References: <44875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44875#issuecomment-412130250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44875&attempt_id=514febdf-83ae-45f1-ac2b-621c33bd5eac)

Attempted: gdbm

Partial log (click to expand)
```
these paths will be fetched (0.15 MiB download, 0.60 MiB unpacked):
  /nix/store/zd24kjkx4gji3zj543r7fjxisz2ddfq9-gdbm-1.17
fetching path ‘/nix/store/zd24kjkx4gji3zj543r7fjxisz2ddfq9-gdbm-1.17’...

*** Downloading ‘https://nix-cache.s3.amazonaws.com/nar/0q55l1q04hhjzwaxm87x674ip28qsiy4b47r4l7pv7mmbahkbf3m.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/zd24kjkx4gji3zj543r7fjxisz2ddfq9-gdbm-1.17’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 88  156k   88  138k    0     0   138k      0  0:00:01 --:--:--  0:00:01  531k
100  156k  100  156k    0     0   156k      0  0:00:01 --:--:--  0:00:01  597k

/nix/store/zd24kjkx4gji3zj543r7fjxisz2ddfq9-gdbm-1.17
```
