From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django_extensions: 2.2.3 -> 2.2.5
Date: Sat, 02 Nov 2019 23:34:59 +0000
Message-ID: <72632.r310793256@nixpkgs.nixlore.dev>
In-Reply-To: <72632@nixpkgs.nixlore.dev>
References: <72632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72632#pullrequestreview-310793256
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures are broken on master)
diff LGTM

```
[8 built (4 failed), 6 copied (74.0 MiB), 27.7 MiB DL]
error: build of '/nix/store/v47y459nd5z01byr3gsrn5i6kin2azvn-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72632
4 package failed to build:
python37Packages.hyperkitty python37Packages.mailman-web python38Packages.hyperkitty python38Packages.mailman-web

4 package were build:
paperless python27Packages.django_extensions python37Packages.django_extensions python38Packages.django_extensions
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
