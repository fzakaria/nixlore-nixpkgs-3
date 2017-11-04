From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: fix cmake cleanup on darwin
Date: Sat, 04 Nov 2017 14:15:35 +0000
Message-ID: <31213.r74256264@nixpkgs.nixlore.dev>
In-Reply-To: <31213@nixpkgs.nixlore.dev>
References: <31213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31213#pullrequestreview-74256264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For system: x86_64-linux

```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 23 16.0M   23 3784k    0     0  3784k      0  0:00:04 --:--:--  0:00:04 5026k
 62 16.0M   62 10.0M    0     0  10.0M      0  0:00:01  0:00:01 --:--:-- 5728k
100 16.0M  100 16.0M    0     0  8206k      0  0:00:02  0:00:02 --:--:-- 6056k

fetching path ‘/nix/store/cfywmws250ydn7p01ljvgblcvzv0sdba-pcl-1.8.1’...

*** Downloading ‘https://cache.nixos.org/nar/07dn5sn8p9p40n7hj5ff2wvqmmwjdfx1zyygmajlm5yknqgvl81z.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/cfywmws250ydn7p01ljvgblcvzv0sdba-pcl-1.8.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 18 13.8M   18 2657k    0     0  2657k      0  0:00:05 --:--:--  0:00:05 3942k
 64 13.8M   64 9121k    0     0  9121k      0  0:00:01  0:00:01 --:--:-- 4960k
100 13.8M  100 13.8M    0     0  7108k      0  0:00:02  0:00:02 --:--:-- 4925k
100 13.8M  100 13.8M    0     0  7108k      0  0:00:02  0:00:02 --:--:-- 4925k

/nix/store/cfywmws250ydn7p01ljvgblcvzv0sdba-pcl-1.8.1
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
