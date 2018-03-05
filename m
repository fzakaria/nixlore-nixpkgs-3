From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-sql-proxy: init at 1.11
Date: Mon, 05 Mar 2018 23:11:17 +0000
Message-ID: <36358.c370601160@nixpkgs.nixlore.dev>
In-Reply-To: <36358@nixpkgs.nixlore.dev>
References: <36358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36358#issuecomment-370601160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36358&attempt_id=d7139d1d-23e0-4553-b976-b3186baebaea)

Partial log (click to expand)
```
Receiving objects: 100% (928/928), 5.69 MiB | 2.78 MiB/s   
Receiving objects: 100% (928/928), 6.32 MiB | 2.73 MiB/s, done.
Resolving deltas:   0% (0/117)   
Resolving deltas:   1% (2/117)   
Resolving deltas:   2% (3/117)   
Resolving deltas:   6% (8/117)   
Resolving deltas:   7% (9/117)   
Resolving deltas:   8% (10/117)   
Resolving deltas:  11% (14/117)   
Resolving deltas:  15% (18/117)   
Resolving deltas:  16% (19/117)   
Resolving deltas:  23% (27/117)   
Resolving deltas:  28% (33/117)   
Resolving deltas:  29% (35/117)   
Resolving deltas:  31% (37/117)   
Resolving deltas:  32% (38/117)   
Resolving deltas:  33% (39/117)   
Resolving deltas:  35% (41/117)   
Resolving deltas:  38% (45/117)   
Resolving deltas:  42% (50/117)   
Resolving deltas:  43% (51/117)   
Resolving deltas:  44% (52/117)   
Resolving deltas:  45% (53/117)   
Resolving deltas:  46% (54/117)   
Resolving deltas:  47% (55/117)   
Resolving deltas:  55% (65/117)   
Resolving deltas:  57% (67/117)   
Resolving deltas:  58% (69/117)   
Resolving deltas:  59% (70/117)   
Resolving deltas:  61% (72/117)   
Resolving deltas:  62% (73/117)   
Resolving deltas:  64% (75/117)   
Resolving deltas:  66% (78/117)   
Resolving deltas:  67% (79/117)   
Resolving deltas:  68% (80/117)   
Resolving deltas:  70% (82/117)   
Resolving deltas:  71% (84/117)   
Resolving deltas:  72% (85/117)   
Resolving deltas:  73% (86/117)   
Resolving deltas:  74% (87/117)   
Resolving deltas:  75% (88/117)   
Resolving deltas:  76% (89/117)   
Resolving deltas:  78% (92/117)   
Resolving deltas:  79% (93/117)   
Resolving deltas:  82% (97/117)   
Resolving deltas:  83% (98/117)   
Resolving deltas:  84% (99/117)   
Resolving deltas:  85% (100/117)   
Resolving deltas:  86% (101/117)   
Resolving deltas:  87% (102/117)   
Resolving deltas:  88% (104/117)   
Resolving deltas:  89% (105/117)   
Resolving deltas:  90% (106/117)   
Resolving deltas:  91% (107/117)   
Resolving deltas:  92% (108/117)   
Resolving deltas:  94% (111/117)   
Resolving deltas:  95% (112/117)   
Resolving deltas:  96% (113/117)   
Resolving deltas:  97% (114/117)   
Resolving deltas:  98% (115/117)   
Resolving deltas: 100% (117/117)   
Resolving deltas: 100% (117/117), done.
From https://code.googlesource.com/google-api-go-client
 * branch            HEAD       -> FETCH_HEAD

 46 45.0M   46 21.0M    0     0  8203k      0  0:00:05  0:00:02  0:00:03 8200kSwitched to a new branch 'fetchgit'
removing `.git'...

 72 45.0M   72 32.6M    0     0  9067k      0  0:00:05  0:00:03  0:00:02 9065k
 98 45.0M   98 44.3M    0     0  9662k      0  0:00:04  0:00:04 --:--:-- 9660k
100 45.0M  100 45.0M    0     0  9591k      0  0:00:04  0:00:04 --:--:-- 10.3M

cannot build derivation ‘/nix/store/x63rszfmf8f96bg737bspi092hvngnfk-cloud-sql-proxy-1.11.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/x63rszfmf8f96bg737bspi092hvngnfk-cloud-sql-proxy-1.11.drv’ failed
```
