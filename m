From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django: fix CVE-2019-12781
Date: Thu, 04 Jul 2019 00:51:52 +0000
Message-ID: <64270.r257788719@nixpkgs.nixlore.dev>
In-Reply-To: <64270@nixpkgs.nixlore.dev>
References: <64270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64270#pullrequestreview-257788719
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64270` fails on 2 packages, but those 2 are broken on master
diff LGTM

```
[113 built (2 failed), 353 copied (761.5 MiB), 148.1 MiB DL]
error: build of '/nix/store/agi3yx3s86dnv95j659z4dhsm0jm0f95-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64270
2 package failed to build:
python27Packages.django_evolution python27Packages.suseapi

109 package were build:
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
