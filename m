From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Mon, 14 Jan 2019 19:40:40 +0000
Message-ID: <51025.c454134762@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-454134762
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth so what would be the proper way to import a file from `nixpkgs` after 5f894a6? E.g.
```
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-base.nix>
  ];
```
is no longer working.
