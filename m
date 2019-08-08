From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Thu, 08 Aug 2019 11:28:15 +0000
Message-ID: <65222.c519479505@nixpkgs.nixlore.dev>
In-Reply-To: <65222@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#issuecomment-519479505
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're renaming the package to `libmysql` I think the directory structure should reflect that. I might even suggest putting a `libmysql` folder alongside `mariadb`.
> 
> Speaking of which, why are we renaming it to `libmysql`? Upstream, Debian, and Arch all call it `libmysqlclient`.

libmysql was also used before
https://github.com/NixOS/nixpkgs/blob/release-16.03/pkgs/top-level/all-packages.nix#L9787
