From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.flask_login: 0.4.1 -> 0.5.0
Date: Sun, 23 Feb 2020 21:54:08 +0000
Message-ID: <80683.r363125109@nixpkgs.nixlore.dev>
In-Reply-To: <80683@nixpkgs.nixlore.dev>
References: <80683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80683#pullrequestreview-363125109
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in flask-appbuilder package

```
[5 built (2 failed), 2 copied (3.4 MiB), 2.0 MiB DL]
error: build of '/nix/store/8b92ysxxgxcd2ni8xhc5z7b5r5ny9x7j-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80683
4 package failed to build:
apache-airflow python37Packages.flask-appbuilder python38Packages.apache-airflow python38Packages.flask-appbuilder

4 package built:
flexget python27Packages.flask_login python37Packages.flask_login python38Packages.flask_lo
```
