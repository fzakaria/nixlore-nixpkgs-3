From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.bitstruct: 8.8.1 -> 8.10.0
Date: Wed, 06 May 2020 17:01:53 +0000
Message-ID: <87099.r406811584@nixpkgs.nixlore.dev>
In-Reply-To: <87099@nixpkgs.nixlore.dev>
References: <87099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87099#pullrequestreview-406811584
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/87099
2 packages failed to build:
python38Packages.canmatrix python38Packages.canopen

16 packages built:
google-music-scripts python27Packages.bitstruct python27Packages.canmatrix python27Packages.canopen python37Packages.audio-metadata python37Packages.bitstruct python37Packages.canmatrix python37Packages.canopen python37Packages.google-music python37Packages.google-music-proto python37Packages.google-music-utils python38Packages.audio-metadata python38Packages.bitstruct python38Packages.google-music python38Packages.google-music-proto python38Packages.google-music-utils
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
