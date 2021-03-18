From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribusUnstable: PDF import fails
Date: Thu, 18 Mar 2021 12:31:15 +0000
Message-ID: <71154.c801887676@nixpkgs.nixlore.dev>
In-Reply-To: <71154@nixpkgs.nixlore.dev>
References: <71154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71154#issuecomment-801887676
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think its clear what scribusUnstable is missing:
> 
> https://github.com/NixOS/nixpkgs/blob/0408ccf4ffe0eb4c56b2086ed6bec72589cabb5f/pkgs/applications/office/scribus/default.nix#L32-L36

You're right. Adding that `postPatch` fixes it. I'll send a MR.
