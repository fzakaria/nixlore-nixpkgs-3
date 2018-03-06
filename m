From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: 4.8.2 -> 4.8.3
Date: Tue, 06 Mar 2018 20:50:40 +0000
Message-ID: <36388.c370923552@nixpkgs.nixlore.dev>
In-Reply-To: <36388@nixpkgs.nixlore.dev>
References: <36388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36388#issuecomment-370923552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36388&attempt_id=e2bd2dc0-bd12-4863-ab4e-08574799da31)

Partial log (click to expand)
```
remote: Counting objects: 27, done.        
remote: Compressing objects:   3% (1/26)           
remote: Compressing objects:   7% (2/26)           
remote: Compressing objects:  11% (3/26)           
remote: Compressing objects:  15% (4/26)           
remote: Compressing objects:  19% (5/26)           
remote: Compressing objects:  23% (6/26)           
remote: Compressing objects:  26% (7/26)           
remote: Compressing objects:  30% (8/26)           
remote: Compressing objects:  34% (9/26)           
remote: Compressing objects:  38% (10/26)           
remote: Compressing objects:  42% (11/26)           
remote: Compressing objects:  46% (12/26)           
remote: Compressing objects:  50% (13/26)           
remote: Compressing objects:  53% (14/26)           
remote: Compressing objects:  57% (15/26)           
remote: Compressing objects:  61% (16/26)           
remote: Compressing objects:  65% (17/26)           
remote: Compressing objects:  69% (18/26)           
remote: Compressing objects:  73% (19/26)           
remote: Compressing objects:  76% (20/26)           
remote: Compressing objects:  80% (21/26)           
remote: Compressing objects:  84% (22/26)           
remote: Compressing objects:  88% (23/26)           
remote: Compressing objects:  92% (24/26)           
remote: Compressing objects:  96% (25/26)           
remote: Compressing objects: 100% (26/26)           
remote: Compressing objects: 100% (26/26), done.        
remote: Total 27 (delta 0), reused 20 (delta 0)        
From git://git.qemu-project.org/vgabios
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
output path ‘/nix/store/f04znbzvgdknjwx43nyhx90yfn6nwry1-qemu-xen’ has r:sha256 hash ‘0lb7zd5nvr6znx47z93nbq4gj8xfb3622s8r2cvmpqmwnmlc3nd4’ when ‘090ibcgs3xwmavk9yg2vaqr3xp9hirnfd3r40ccvrl49c5x58w3g’ was expected
cannot build derivation ‘/nix/store/dwyfg793bys25nx2x384qj41nq18h3rr-xen-4.8.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dwyfg793bys25nx2x384qj41nq18h3rr-xen-4.8.3.drv’ failed
```
