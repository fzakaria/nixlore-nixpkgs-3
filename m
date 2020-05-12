From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.kubernetes: 10.0.1 -> 11.0.0
Date: Tue, 12 May 2020 18:49:41 +0000
Message-ID: <87347.r410328024@nixpkgs.nixlore.dev>
In-Reply-To: <87347@nixpkgs.nixlore.dev>
References: <87347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87347#pullrequestreview-410328024
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

causes regressions with test suite:
```
https://github.com/NixOS/nixpkgs/pull/87347
3 packages marked as broken and skipped:
fluidasserts python37Packages.fluidasserts python37Packages.rl-coach

3 packages failed to build:
patroni python37Packages.kubernetes python38Packages.kubernetes

1 package built:
python27Packages.kubernete
```
