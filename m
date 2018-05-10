From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Thu, 10 May 2018 20:09:59 +0000
Message-ID: <40040.c388170643@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388170643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=f2893876-6edf-405e-8e1a-db52903c7b96)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
trying http://git.savannah.gnu.org/cgit/config.git/plain/config.sub?id=b75cdc942a6172f63b34faf642b8c797239f6776
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 36408  100 36408    0     0   190k      0 --:--:-- --:--:-- --:--:--  190k
100 44166  100 44166    0     0   138k      0 --:--:-- --:--:-- --:--:--  138k
building '/nix/store/lqhmipxdv7d04fbbqyjwzda6j38wiisr-gnu-config-2016-12-31.drv'...
/nix/store/66nxlik567z73rk0blg8zypwda9i3wxh-binutils-wrapper-2.30
/nix/store/6gbpiyv4xqrv0rza1v9rzcxkr3f0w2hs-gnu-config-2016-12-31
```
