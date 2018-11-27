From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Hollow Knight freezes
Date: Tue, 27 Nov 2018 18:32:10 +0000
Message-ID: <35453.c442167142@nixpkgs.nixlore.dev>
In-Reply-To: <35453@nixpkgs.nixlore.dev>
References: <35453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35453#issuecomment-442167142
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hollow knight just works under linux steam for me, but does suffer from the occasional freezing problem
```
[clever@amd-nixos:~]$ type steam
steam is /run/current-system/sw/bin/steam

[clever@amd-nixos:~]$ realpath  /run/current-system/sw/bin/steam
/nix/store/spqbkjhwz3vykp1calqyk09g1rd0k1cv-steam/bin/steam
[clever@amd-nixos:~]$ nixos-version 
19.03pre158041.179b8146e66 (Koi)
```
