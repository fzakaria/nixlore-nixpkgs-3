From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update
Date: Mon, 11 May 2020 22:50:12 +0000
Message-ID: <86243.r409584773@nixpkgs.nixlore.dev>
In-Reply-To: <86243@nixpkgs.nixlore.dev>
References: <86243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86243#pullrequestreview-409584773
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `winePackages.staging`
@GrahamcOfBorg build winePackages.staging

```
3 packages marked as broken and skipped:
lutris lutris-free lutris-unwrapped

1 package failed to build:
winePackages.staging

5 packages built:
pipelight wine-staging winePackages.unstable wineWowPackages.staging wineWowPackages.unstable
```
