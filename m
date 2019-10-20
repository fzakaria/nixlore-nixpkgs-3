From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: setuptools/wheel/pip now bootstrap from source
Date: Sun, 20 Oct 2019 17:42:01 +0000
Message-ID: <71438.r304269440@nixpkgs.nixlore.dev>
In-Reply-To: <71438@nixpkgs.nixlore.dev>
References: <71438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71438#pullrequestreview-304269440
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

able to build pytest on all the platforms (skipped 38 because it's broken on master, might work on staging though...)

```
[10:31:59] jon@jon-desktop /home/jon/projects/nixpkgs ((9986d39a9f9...))
$ nix build -f . --keep-going pythonPackages.pytest python35Packages.pytest python36Packages.pytest python37Packages.pytest python38Packages.python
[100 built, 2 copied, 0.0 MiB DL]
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
