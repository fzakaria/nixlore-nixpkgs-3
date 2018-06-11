From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: quoted arguments in curlOpts don't work
Date: Mon, 11 Jun 2018 03:38:58 +0000
Message-ID: <41820.c396114016@nixpkgs.nixlore.dev>
In-Reply-To: <41820@nixpkgs.nixlore.dev>
References: <41820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41820#issuecomment-396114016
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej 
> This seems difficult to support.


I honestly think someone would expect this to just work like that. Perhaps there should be a note somewhere, if no one is interested in supporting this, that you cannot use quoted args here.

> You could use -H PRIVATE-TOKEN:XXXXXXX or -H @headers.txt (e.g. -H @${writeText "headers.txt" "PRIVATE-TOKEN: XXXXXXX"}) instead.

Either of those are a workaround for me at least :+1: . But there could be more complex times when this isn't enough.
