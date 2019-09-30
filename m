From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.google_resumable_media: 0.3.2 -> 0.4.1
Date: Mon, 30 Sep 2019 23:35:51 +0000
Message-ID: <69768.r295305337@nixpkgs.nixlore.dev>
In-Reply-To: <69768@nixpkgs.nixlore.dev>
References: <69768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69768#pullrequestreview-295305337
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

concur with @risicle , this suite should be upgraded in unison. Do not merge :)

```
[3 built (4 failed), 64 copied (452.6 MiB), 79.9 MiB DL]
error: build of '/nix/store/606wklbpjq84na83iggd7ilv4inb01f3-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69768
4 package failed to build:
python27Packages.google_cloud_bigquery python27Packages.google_cloud_storage python37Packages.google_cloud_bigquery python37Packages.google_cloud_storage

2 package were build:
python27Packages.google_resumable_media python37Packages.google_resumable_media
```
