From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: splitString illogical behaviour
Date: Mon, 15 May 2017 13:32:53 +0000
Message-ID: <23681.c301475760@nixpkgs.nixlore.dev>
In-Reply-To: <23681@nixpkgs.nixlore.dev>
References: <23681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23681#issuecomment-301475760
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed on master:

```
nix-repl> splitString ":" ":a:"
[ "" "a" "" ]
```
