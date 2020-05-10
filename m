From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.zeroconf: 0.24.5 -> 0.26.0
Date: Sun, 10 May 2020 16:36:22 +0000
Message-ID: <87459.r408761047@nixpkgs.nixlore.dev>
In-Reply-To: <87459@nixpkgs.nixlore.dev>
References: <87459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87459#pullrequestreview-408761047
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/87459
2 package marked as broken and skipped:
python37Packages.aioesphomeapi python38Packages.aioesphomeapi

1 package failed to build:
python37Packages.pyatv

16 package built:
catt cura curaLulzbot gnomecast home-assistant home-assistant-cli python37Packages.HAP-python python37Packages.PyChromecast python37Packages.netdisco python37Packages.python-miio python37Packages.zeroconf python38Packages.HAP-python python38Packages.PyChromecast python38Packages.netdisco python38Packages.python-miio python38Packages.zeroconf
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
