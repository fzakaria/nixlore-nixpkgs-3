From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.zeroconf: 0.26.0 -> 0.26.1
Date: Wed, 27 May 2020 18:28:27 +0000
Message-ID: <88740.r419498877@nixpkgs.nixlore.dev>
In-Reply-To: <88740@nixpkgs.nixlore.dev>
References: <88740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88740#pullrequestreview-419498877
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/88740
3 packages failed to build:
python37Packages.aioesphomeapi python37Packages.pyatv python38Packages.aioesphomeapi

16 packages built:
catt cura curaLulzbot gnomecast home-assistant home-assistant-cli python37Packages.HAP-python python37Packages.PyChromecast python37Packages.netdisco python37Packages.python-miio python37Packages.zeroconf python38Packages.HAP-python python38Packages.PyChromecast python38Packages.netdisco python38Packages.python-miio python38Packages.zeroconf
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
