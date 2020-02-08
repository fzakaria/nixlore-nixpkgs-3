From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.django: 1.11 -> 2.2
Date: Sat, 08 Feb 2020 23:10:25 +0000
Message-ID: <78711.c583786009@nixpkgs.nixlore.dev>
In-Reply-To: <78711@nixpkgs.nixlore.dev>
References: <78711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78711#issuecomment-583786009
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, still broken packages are:

```
$ nix-review pr 78711
[…]
6 package failed to build:
python37Packages.google_cloud_error_reporting python37Packages.google_cloud_logging python37Packages.pelican python38Packages.google_cloud_error_reporting python38Packages.google_cloud_logging python38Packages.pelican

139 package built:
[…]
```
