From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil: init at 1.3.0
Date: Fri, 09 Feb 2018 17:04:46 +0000
Message-ID: <34600.c364494562@nixpkgs.nixlore.dev>
In-Reply-To: <34600@nixpkgs.nixlore.dev>
References: <34600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34600#issuecomment-364494562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34600&attempt_id=1e8e2875-efdc-4b70-86ba-acd0603acde0)

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 34140  100 34140    0     0   122k      0 --:--:-- --:--:-- --:--:--  122k


  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0 17.0M    0  170k    0     0   125k      0  0:02:19  0:00:01  0:02:18  125k
  4 17.0M    4  745k    0     0   320k      0  0:00:54  0:00:02  0:00:52  319k
 12 17.0M   12 2176k    0     0   654k      0  0:00:26  0:00:03  0:00:23  654k
 29 17.0M   29 5128k    0     0  1181k      0  0:00:14  0:00:04  0:00:10 1181k
 55 17.0M   55 9720k    0     0  1824k      0  0:00:09  0:00:05  0:00:04 2016k
 94 17.0M   94 16.0M    0     0  2600k      0  0:00:06  0:00:06 --:--:-- 3280k
100 17.0M  100 17.0M    0     0  2711k      0  0:00:06  0:00:06 --:--:-- 4060k
unpacking source archive /tmp/nix-build-source.drv-0/Sil-130-src.zip
error: zip file must contain a single file or directory.
hint: Pass stripRoot=false; to fetchzip to assume flat list of files.
builder for ‘/nix/store/fms5bz66ym6jgclzzwalvs8izyb7qrm2-source.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/s6dw3axfrybqgprslv1ihj9wxnfk365g-Sil-1.3.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/s6dw3axfrybqgprslv1ihj9wxnfk365g-Sil-1.3.0.drv’ failed
```
