From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecs-agent: 1.14.0 -> 1.18.0-1
Date: Sun, 24 Jun 2018 19:32:04 +0000
Message-ID: <42359.c399781388@nixpkgs.nixlore.dev>
In-Reply-To: <42359@nixpkgs.nixlore.dev>
References: <42359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42359#issuecomment-399781388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42359&attempt_id=62e2e137-27e9-4757-b931-7b931d5289ce)

Attempted: ecs-agent

Partial log (click to expand)
```
trying https://github.com/aws/amazon-ecs-agent/archive/v1.18.0-1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   131    0   131    0     0   1212      0 --:--:-- --:--:-- --:--:--  1212
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/3l3yn4zf8yr89p2ccxv4py87z5cy5yb1-source.drv' failed with exit code 1
cannot build derivation '/nix/store/m0qwms1sjyw1d02gm3a9c494rpyg21n1-amazon-ecs-agent-1.18.0-1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m0qwms1sjyw1d02gm3a9c494rpyg21n1-amazon-ecs-agent-1.18.0-1.drv' failed
```
