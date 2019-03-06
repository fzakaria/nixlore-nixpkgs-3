From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coursier: update to 1.1.0-M13
Date: Wed, 06 Mar 2019 08:43:13 +0000
Message-ID: <56914.c470019511@nixpkgs.nixlore.dev>
In-Reply-To: <56914@nixpkgs.nixlore.dev>
References: <56914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56914#issuecomment-470019511
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the latest version actually fails to build on my machine:

```
trying https://github.com/coursier/coursier/releases/download/v1.1.0-M13/coursier
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   598    0   598    0     0   1656      0 --:--:-- --:--:-- --:--:--  1656
100 18485  100 18485    0     0  18356      0  0:00:01  0:00:01 --:--:-- 65549
hash mismatch in fixed-output derivation '/nix/store/la9v390lfxal76jzgh81x7gw7kpwh6az-coursier':
  wanted: sha256:0szqgxf22nmqflpmj0inpcjyqmffpd4vrmgv186b85g15i7504mm
  got:    sha256:132zyfj9vxivz67901air4r7n0j1415dzj5z21ja8dh79r628fxs
cannot build derivation '/nix/store/w6k5hdnwqpg9f4swpmji1hnm49jfism8-coursier-1.1.0-M13.drv': 1 dependencies couldn't be built
```

Closing until I find what the correct way to specify hashes is.
