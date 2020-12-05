From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord has been updated, does not work anymore
Date: Sat, 05 Dec 2020 18:09:39 +0000
Message-ID: <54003.c739329250@nixpkgs.nixlore.dev>
In-Reply-To: <54003@nixpkgs.nixlore.dev>
References: <54003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54003#issuecomment-739329250
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has been fixed in master and 20.09

you can install using:
```
nix-env -f https://github.com/NixOS/nixpkgs/archive/release-20.09.tar.gz -iA discord
```
or use in nix-shell:
```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/release-20.09.tar.gz nix-shell -p discord --run Discord
```
