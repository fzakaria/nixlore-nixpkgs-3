From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.traitsui: 6.1.3 -> 7.0.0
Date: Wed, 27 May 2020 18:46:06 +0000
Message-ID: <88739.r419511511@nixpkgs.nixlore.dev>
In-Reply-To: <88739@nixpkgs.nixlore.dev>
References: <88739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88739#pullrequestreview-419511511
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

seems to break apptools
```
7 packages failed to build:
python27Packages.apptools python37Packages.apptools python37Packages.envisage python37Packages.mayavi python38Packages.apptools python38Packages.envisage python38Packages.mayavi

3 packages built:
python27Packages.traitsui python37Packages.traitsui python38Packages.traitsui
```
