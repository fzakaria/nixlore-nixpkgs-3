From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-sdk: init at 0.33.4
Date: Fri, 24 Aug 2018 16:09:28 +0000
Message-ID: <45320.c415806323@nixpkgs.nixlore.dev>
In-Reply-To: <45320@nixpkgs.nixlore.dev>
References: <45320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45320#issuecomment-415806323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45320&attempt_id=90060f00-1f08-4ced-9dd0-48f232d50607)

Attempted: nwjs, nwjs-sdk

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 91.1M  100 91.1M    0     0  6293k      0  0:00:14  0:00:14 --:--:-- 8346k
fixed-output derivation produced path '/nix/store/3ra8028g8fq37qmc4f4lgfi07a0mvpjw-nwjs-sdk-v0.32.2-linux-x64.tar.gz' with sha256 hash '14fpyaj3p4v0sxmapfwwrdny4nipxhmv1zh1fv2d0zqpkgyyl2s5' instead of the expected hash '0w2clqp3r25931cdbzil2hsld88hjhgv9d470bk735mk9sraikxz'
copying path '/nix/store/lfq10zskhanl9k7f65my03b5hv5090xn-ffmpeg-3.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/lylymzsvx53s97ly52zjfwjiqjaly4iw-ffmpeg-3.4.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/aprarwrl2jd7qi7apprhjfwq1chzqy85-nwjs-env' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/m42n4is3xnxi71b7i08hlscb0m2hkfzh-nwjs-0.32.2.drv': 1 dependencies couldn't be built
copying path '/nix/store/gdacy0j8izkzcivp4crznzm9bklvrpn5-nwjs-0.32.2' from 'https://cache.nixos.org'...
error: build of '/nix/store/m42n4is3xnxi71b7i08hlscb0m2hkfzh-nwjs-0.32.2.drv' failed
```
