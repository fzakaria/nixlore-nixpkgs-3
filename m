From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 11.2.202.577 -> 11.2.202.616
Date: Fri, 08 Apr 2016 13:58:29 +0000
Message-ID: <14535.c207442665@nixpkgs.nixlore.dev>
In-Reply-To: <14535@nixpkgs.nixlore.dev>
References: <14535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14535#issuecomment-207442665
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged to master: https://github.com/NixOS/nixpkgs/commit/28232c374687d9ab401ac55e3061bc067d120969

@taku0 Thanks for your fast response! Regarding testing:
```
> nix-build -E '(import <nixpkgs> {}).pkgsi686Linux.flashplayer.override { debug = true; }'
```
