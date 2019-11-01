From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-cors: fix build
Date: Fri, 01 Nov 2019 23:33:11 +0000
Message-ID: <72479.r310736699@nixpkgs.nixlore.dev>
In-Reply-To: <72479@nixpkgs.nixlore.dev>
References: <72479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72479#pullrequestreview-310736699
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are unrelated)
diff LGTM
commits LGTM

```
[4 built (5 failed), 84 copied (154.0 MiB), 40.5 MiB DL]
error: build of '/nix/store/ahpxpabmhmlkgja9c0aqx5a8lzmh7wnz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72479
5 package failed to build:
python37Packages.alerta-server python37Packages.blaze python37Packages.runway-python python38Packages.alerta-server python38Packages.runway-python

4 package were build:
flexget python27Packages.flask-cors python37Packages.flask-cors python38Packages.flask-cors
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
