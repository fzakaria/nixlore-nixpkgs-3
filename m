From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build pkgsStatic.mariadb.connector-c
Date: Thu, 27 Feb 2025 19:49:04 +0000
Message-ID: <51885.c2688964646@nixpkgs.nixlore.dev>
In-Reply-To: <51885@nixpkgs.nixlore.dev>
References: <51885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51885#issuecomment-2688964646
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine today:

```
% nix-build -A pkgsStatic.mariadb-connector-c
/nix/store/4z4lx5r4y4dy7j8k8xsc5z696r8kvwnc-mariadb-connector-c-static-x86_64-unknown-linux-musl-3.3.5
```
