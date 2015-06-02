From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotNET packages
Date: Tue, 02 Jun 2015 10:43:15 +0000
Message-ID: <7955.c107913004@nixpkgs.nixlore.dev>
In-Reply-To: <7955@nixpkgs.nixlore.dev>
References: <7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7955#issuecomment-107913004
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @bobvanderlinden

@lethalman now we're in shell string hell (as I thought we might be).

So, if

``` nix
xBuildFlags = [ "/p:a=\"b c\"" "/p:d=\"e f\"" ]
```

How do you call

``` bash
xbuild $xBuildFlags
```

such that xbuild sees 2 extra argvs?
