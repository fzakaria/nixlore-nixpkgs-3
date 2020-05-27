From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.nbsmoke: 0.3.0 -> 0.4.1
Date: Wed, 27 May 2020 19:20:13 +0000
Message-ID: <88685.r419538159@nixpkgs.nixlore.dev>
In-Reply-To: <88685@nixpkgs.nixlore.dev>
References: <88685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88685#pullrequestreview-419538159
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/88685
2 packages failed to build:
python37Packages.datashader python38Packages.datashader

14 packages built:
python27Packages.colorcet python27Packages.hvplot python27Packages.nbsmoke python27Packages.runway-python python37Packages.colorcet python37Packages.hvplot python37Packages.intake python37Packages.nbsmoke python37Packages.runway-python python38Packages.colorcet python38Packages.hvplot python38Packages.intake python38Packages.nbsmoke python38Packages.runway-python
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
