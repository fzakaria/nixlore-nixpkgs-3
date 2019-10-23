From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.django_extensions: 2.1.9 -> 2.2.3
Date: Wed, 23 Oct 2019 15:57:01 +0000
Message-ID: <71809.r306005615@nixpkgs.nixlore.dev>
In-Reply-To: <71809@nixpkgs.nixlore.dev>
References: <71809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71809#pullrequestreview-306005615
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
paperless executable still seems to work

```
[9 built (6 failed), 103 copied (220.2 MiB), 75.0 MiB DL]
error: build of '/nix/store/czqlgyp63mdwa25flg2xyc48a9wqipl6-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71809
3 package failed to build:
python38Packages.django_extensions python38Packages.hyperkitty python38Packages.mailman-web

5 package were build:
paperless python27Packages.django_extensions python37Packages.django_extensions python37Packages.hyperkitty python37Packages.mailman-web
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
