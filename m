From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Fri, 07 Jun 2019 10:46:06 +0000
Message-ID: <62769.c499840896@nixpkgs.nixlore.dev>
In-Reply-To: <62769@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#issuecomment-499840896
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is used for inspecting and debugging network issues when using Session Initiation Protocol (SIP). Maybe this [screenshots](https://github.com/irontec/sngrep/wiki/Screenshots) make it a little clearer :)
> 
TBH networking is a magic black box to me, but from what I can tell the program works

> For NixOS I have found that for wireshark this is solved by [using linux capabilities](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/wireshark.nix). I would have to look into that, so I think that would be another PR.

It would be fine for this to be a separate PR
