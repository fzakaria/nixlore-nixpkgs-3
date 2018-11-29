From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg packages don't cross compile
Date: Thu, 29 Nov 2018 04:48:52 +0000
Message-ID: <51178.c442705388@nixpkgs.nixlore.dev>
In-Reply-To: <51178@nixpkgs.nixlore.dev>
References: <51178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51178#issuecomment-442705388
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @globin,

``` 
depsBuildBuils = [ buildPackages.stdenv.cc ];
```

seems to fix the cpp problem. Not sure if its gonna work when I move it to the target, thnx anyway.
