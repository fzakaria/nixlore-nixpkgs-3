From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.moderngl_window: init at 1.2.0
Date: Mon, 04 Nov 2019 10:13:48 +0000
Message-ID: <67399.r310972235@nixpkgs.nixlore.dev>
In-Reply-To: <67399@nixpkgs.nixlore.dev>
References: <67399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67399#pullrequestreview-310972235
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are related to other packages)
diff LGTM

```
[26 built (7 failed), 44 copied (927.0 MiB), 533.4 MiB DL]
error: build of '/nix/store/y3m0m0jwwx9nlm5321ay4cs96ykdrhbx-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67399
4 package failed to build:
python27Packages.baselines python37Packages.baselines python37Packages.rl-coach python38Packages.baselines

14 package were build:
printrun python27Packages.gym python27Packages.pyglet python27Packages.pytmx python37Packages.gym python37Packages.moderngl-window python37Packages.pyglet python37Packages.pytmx python37Packages.roboschool python38Packages.gym python38Packages.moderngl-window python38Packages.pyglet python38Packages.pytmx python38Packages.roboschool
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
