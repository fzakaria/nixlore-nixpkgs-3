From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.holidays: init at 0.9.11
Date: Fri, 25 Oct 2019 05:15:35 +0000
Message-ID: <71965.r306986111@nixpkgs.nixlore.dev>
In-Reply-To: <71965@nixpkgs.nixlore.dev>
References: <71965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71965#pullrequestreview-306986111
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
repo looks fairly active

```
[5 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71965
3 package were build:
python27Packages.holidays python37Packages.holidays python38Packages.holidays
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71965]$ nix path-info -Sh ./results/python38Packages.holidays
/nix/store/87249x0h857gnkm13zfbnby77p9bgs6d-python3.8-holidays-0.9.11     99.7M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
