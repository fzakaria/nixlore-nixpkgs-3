From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python27Packages.ua-parser: 0.8.0 -> 0.9.0
Date: Sun, 09 Feb 2020 20:53:38 +0000
Message-ID: <79647.r355632779@nixpkgs.nixlore.dev>
In-Reply-To: <79647@nixpkgs.nixlore.dev>
References: <79647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79647#pullrequestreview-355632779
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regressions in user-agents package:
```
[4 built (3 failed), 5 copied (2.3 MiB), 0.6 MiB DL]
error: build of '/nix/store/p8i7y1b057xivwjafkbyzndw8k9c07fq-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79647
3 package failed to build:
python27Packages.user-agents python37Packages.user-agents python38Packages.user-agents

3 package built:
python27Packages.ua-parser python37Packages.ua-parser python38Packages.ua-parser
```
