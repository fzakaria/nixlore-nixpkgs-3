From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.flask-babelex: 0.9.3 -> 0.9.4
Date: Tue, 25 Feb 2020 08:07:45 +0000
Message-ID: <80942.r363935025@nixpkgs.nixlore.dev>
In-Reply-To: <80942@nixpkgs.nixlore.dev>
References: <80942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80942#pullrequestreview-363935025
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failure broken on master
```
[9 built (1 failed), 19 copied (5.4 MiB), 1.1 MiB DL]
error: build of '/nix/store/jkq2nb30i32gc9ank7z3yn290630ipcy-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80942
1 package failed to build:
python38Packages.apache-airflow

8 package built:
apache-airflow buku python27Packages.flask-admin python27Packages.flask-babelex python37Packages.flask-admin python37Packages.flask-babelex python38Packages.flask-admin python38Packages.flask-babelex
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
