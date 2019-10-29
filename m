From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmymoney: fix build
Date: Tue, 29 Oct 2019 09:29:41 +0000
Message-ID: <72221.r308371009@nixpkgs.nixlore.dev>
In-Reply-To: <72221@nixpkgs.nixlore.dev>
References: <72221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72221#pullrequestreview-308371009
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
kmymoney launches fine

```
[4 built (1 failed), 149 copied (488.2 MiB), 86.3 MiB DL]
error: build of '/nix/store/wrywxdg732501qays5rbdq1lykybpahs-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72221
1 package failed to build:
python27Packages.weboob

3 package were build:
kmymoney python37Packages.weboob python38Packages.weboob
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
