From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.34 -> 2.4.35
Date: Tue, 25 Sep 2018 14:49:25 +0000
Message-ID: <47328.c424375010@nixpkgs.nixlore.dev>
In-Reply-To: <47328@nixpkgs.nixlore.dev>
References: <47328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47328#issuecomment-424375010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47328&attempt_id=0821c07d-5923-4dbe-a4db-610d1edbd832)

Attempted: apacheHttpd

Partial log (click to expand)
```
building '/nix/store/lpxhxb3579dw6d2magqkq6z7h8gpa999-httpd-2.4.35.tar.bz2.drv'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
copying path '/nix/store/b96db2pgsjq264jc7hc6yrqnlnlv6lv0-apr-util-1.6.1-dev' from 'https://cache.nixos.org'...
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: retry: Resource temporarily unavailable
/nix/store/qjk2h301faawvbnhv5azhyiaw6vrqalg-builder.sh: fork: Resource temporarily unavailable
builder for '/nix/store/lpxhxb3579dw6d2magqkq6z7h8gpa999-httpd-2.4.35.tar.bz2.drv' failed with exit code 254
cannot build derivation '/nix/store/grcspag7rqn61b87sl4g33f4xxfkh9cj-apache-httpd-2.4.35.drv': 1 dependencies couldn't be built
error: build of '/nix/store/grcspag7rqn61b87sl4g33f4xxfkh9cj-apache-httpd-2.4.35.drv' failed
```
