From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.Keras: 2.2.4 -> 2.3.0
Date: Tue, 01 Oct 2019 05:24:44 +0000
Message-ID: <69835.r295373057@nixpkgs.nixlore.dev>
In-Reply-To: <69835@nixpkgs.nixlore.dev>
References: <69835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69835#pullrequestreview-295373057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in python3Packages.optuna

```
[5 built (1 failed), 2 copied (559.9 MiB), 76.7 MiB DL]
error: build of '/nix/store/a694fvkapsksjpb9mnh9r6nks8n0c9wi-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69835
1 package failed to build:
python37Packages.optuna

4 package were build:
python27Packages.Keras python27Packages.edward python37Packages.Keras python37Packages.edward
```
