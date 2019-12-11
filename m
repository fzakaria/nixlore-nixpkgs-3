From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google_resumable_media: 0.4.1 -> 0.5.0
Date: Wed, 11 Dec 2019 02:27:07 +0000
Message-ID: <75330.r330266060@nixpkgs.nixlore.dev>
In-Reply-To: <75330@nixpkgs.nixlore.dev>
References: <75330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75330#pullrequestreview-330266060
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fair number of regressions:

```
[6 built (3 failed), 24 copied (16.5 MiB), 7.0 MiB DL]
error: build of '/nix/store/xm3kgm5xxxpp319qxl91q5m6c7fim9lp-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/75330
4 package failed to build:
dvc-with-remotes python37Packages.google_cloud_bigquery python37Packages.google_cloud_storage python38Packages.google_cloud_storage

3 package were built:
python27Packages.google_resumable_media python37Packages.google_resumable_media python38Packages.google_resumable_media
```
