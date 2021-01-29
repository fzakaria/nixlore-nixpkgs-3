From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc crashes with qgnomeplatform enabled
Date: Fri, 29 Jan 2021 14:58:07 +0000
Message-ID: <87667.c769854713@nixpkgs.nixlore.dev>
In-Reply-To: <87667@nixpkgs.nixlore.dev>
References: <87667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87667#issuecomment-769854713
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely yes. See https://github.com/NixOS/nixpkgs/issues/87667#issuecomment-653654896, this has not been fixed. There is pretty much no other way we would fix this aside from hardcoding the schemas inside gtk as mentioned in https://github.com/NixOS/nixpkgs/issues/87667#issuecomment-653656738. 

And there's not really any acceptable workarounds.
