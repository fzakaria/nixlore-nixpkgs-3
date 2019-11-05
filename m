From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.schema: Fix
Date: Tue, 05 Nov 2019 09:42:29 +0000
Message-ID: <72690.r311606189@nixpkgs.nixlore.dev>
In-Reply-To: <72690@nixpkgs.nixlore.dev>
References: <72690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72690#pullrequestreview-311606189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
fixes broken build

```
[7 built (1 failed), 15 copied (12.7 MiB), 6.1 MiB DL]
error: build of '/nix/store/439xqsc9by2i95wkaqwyi12p23mnybir-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72690
1 package failed to build:
dvc-with-remotes

7 package were build:
dvc python27Packages.internetarchive python27Packages.schema python37Packages.internetarchive python37Packages.schema python38Packages.internetarchive python38Packages.schema
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
