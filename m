From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.tomlkit: 0.5.11 -> 0.6.0
Date: Sun, 10 May 2020 16:37:18 +0000
Message-ID: <87436.r408761108@nixpkgs.nixlore.dev>
In-Reply-To: <87436@nixpkgs.nixlore.dev>
References: <87436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87436#pullrequestreview-408761108
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

several regressions, all build on master:
```
https://github.com/NixOS/nixpkgs/pull/87436
9 package failed to build:
aws-sam-cli google-music-scripts python27Packages.poetry python37Packages.aria2p python37Packages.poetry python37Packages.xdg python38Packages.aria2p python38Packages.poetry python38Packages.xdg

3 package built:
python27Packages.tomlkit python37Packages.tomlkit python38Packages.tomlkit
```
