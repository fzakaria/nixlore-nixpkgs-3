From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.feedgenerator: 1.9 -> 1.9.1
Date: Mon, 24 Feb 2020 20:06:47 +0000
Message-ID: <80946.r363664062@nixpkgs.nixlore.dev>
In-Reply-To: <80946@nixpkgs.nixlore.dev>
References: <80946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80946#pullrequestreview-363664062
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
 $ nix-review pr 80946
[…]
https://github.com/NixOS/nixpkgs/pull/80946
2 package failed to build:
python37Packages.pelican python38Packages.pelican

3 package built:
python27Packages.feedgenerator python37Packages.feedgenerator python38Packages.feedgenerator
```

pelican is also broken on master (and on `release-20.03`), this update does not change it.

Homepage should however be updated.
