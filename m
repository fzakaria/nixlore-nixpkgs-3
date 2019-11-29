From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google_resumable_media: 0.4.1 -> 0.5.0
Date: Fri, 29 Nov 2019 21:57:24 +0000
Message-ID: <74549.r324860569@nixpkgs.nixlore.dev>
In-Reply-To: <74549@nixpkgs.nixlore.dev>
References: <74549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74549#pullrequestreview-324860569
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regressions:

```
[4 built (3 failed), 54 copied (163.9 MiB), 28.3 MiB DL]
error: build of '/nix/store/wrqg68gh6sj9yw7qp5md48in8jy32vvd-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74549
4 package failed to build:
dvc-with-remotes python37Packages.google_cloud_bigquery python37Packages.google_cloud_storage python38Packages.google_cloud_storage

3 package were built:
python27Packages.google_resumable_media python37Packages.google_resumable_media python38Packages.google_resumable_media
```
