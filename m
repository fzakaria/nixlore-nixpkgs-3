From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Games updates
Date: Wed, 10 Oct 2012 20:54:50 +0000
Message-ID: <136.c9319240@nixpkgs.nixlore.dev>
In-Reply-To: <136@nixpkgs.nixlore.dev>
References: <136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136#issuecomment-9319240
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the games all build:

``` shell
[jack@needle:nixpkgs]$ nix-build -A pkgs.widelands
/nix/store/nycp0vrrg2y5qhcajv8xmy8xqkihcy8d-widelands-build17
[jack@needle:nixpkgs]$ nix-build -A pkgs.rili
/nix/store/apdh5pxnyy7w4hwcfvd8bsqcik2w0k4r-ri_li-2.0.1
[jack@needle:nixpkgs]$ nix-build -A pkgs.openttd
/nix/store/g7nzkdzkw9hxis7s17m398wwwbbyfqs4-openttd-1.2.2
[jack@needle:nixpkgs]$ nix-build -A pkgs.uqm
/nix/store/azy9nzlhczkhsswi4z15kb7d83wrcjbb-uqm-0.7.0
```
