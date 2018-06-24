From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecs-agent: 1.14.0 -> 1.18.0-1
Date: Sun, 24 Jun 2018 19:32:22 +0000
Message-ID: <42359.c399781410@nixpkgs.nixlore.dev>
In-Reply-To: <42359@nixpkgs.nixlore.dev>
References: <42359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42359#issuecomment-399781410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42359&attempt_id=0f0a6ce0-c651-4eb5-8c14-9e3b253512c9)

Attempted: ecs-agent

Partial log (click to expand)
```
trying https://github.com/aws/amazon-ecs-agent/archive/v1.18.0-1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   131    0   131    0     0    239      0 --:--:-- --:--:-- --:--:--   239
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/5wqyz7qbmhwvfpvnzsr0j94va534f279-source.drv' failed with exit code 1
cannot build derivation '/nix/store/9bdl0q8d5rn1h04552h0fisbl4kfqljp-amazon-ecs-agent-1.18.0-1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9bdl0q8d5rn1h04552h0fisbl4kfqljp-amazon-ecs-agent-1.18.0-1.drv' failed
```
