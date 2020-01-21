From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Tue, 21 Jan 2020 20:36:18 +0000
Message-ID: <78011.r346173862@nixpkgs.nixlore.dev>
In-Reply-To: <78011@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#pullrequestreview-346173862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commits LGTM

python38 failures related to aiohttp package
```
[8 built (1 failed), 2 copied (0.5 MiB), 0.1 MiB DL]
error: build of '/nix/store/rjhi7a5gaxb9g514m4lxnip2lclbfbhj-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78011
2 package failed to build:
python38Packages.plexauth python38Packages.plexwebsocket

5 package built:
python27Packages.plexapi python37Packages.plexapi python37Packages.plexauth python37Packages.plexwebsocket python38Packages.plexapi
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
