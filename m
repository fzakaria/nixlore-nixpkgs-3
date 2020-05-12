From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.parse: 1.12.1 -> 1.15.0
Date: Tue, 12 May 2020 18:50:42 +0000
Message-ID: <87350.r410328771@nixpkgs.nixlore.dev>
In-Reply-To: <87350@nixpkgs.nixlore.dev>
References: <87350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87350#pullrequestreview-410328771
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/87350
3 packages failed to build:
nrfutil python38Packages.behave python38Packages.python-docx

16 packages built:
python27Packages.behave python27Packages.parse python27Packages.parse-type python27Packages.pyparser python27Packages.pytest-bdd python27Packages.python-docx python37Packages.behave python37Packages.parse python37Packages.parse-type python37Packages.pyparser python37Packages.pytest-bdd python37Packages.python-docx python38Packages.parse python38Packages.parse-type python38Packages.pyparser python38Packages.pytest-bdd
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
