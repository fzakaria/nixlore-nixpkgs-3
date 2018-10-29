From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Package scuttlebot
Date: Mon, 29 Oct 2018 10:09:15 +0000
Message-ID: <43661.c433854482@nixpkgs.nixlore.dev>
In-Reply-To: <43661@nixpkgs.nixlore.dev>
References: <43661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43661#issuecomment-433854482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43661&attempt_id=84e420ce-6ceb-43f8-a869-d13793b43ede)

Attempted: nodePackages.scuttlebot

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://registry.npmjs.org/wrap-fn/-/wrap-fn-0.1.5.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4094  100  4094    0     0   173k      0 --:--:-- --:--:-- --:--:--  173k
100  2271  100  2271    0     0  84111      0 --:--:-- --:--:-- --:--:-- 87346
100  2477  100  2477    0     0   134k      0 --:--:-- --:--:-- --:--:--  134k
cannot build derivation '/nix/store/81zf5gh75npp8kpy7fniv3hgcjj1m044-node-scuttlebot-13.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/81zf5gh75npp8kpy7fniv3hgcjj1m044-node-scuttlebot-13.0.1.drv' failed
```
