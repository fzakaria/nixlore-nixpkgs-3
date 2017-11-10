From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building images doesn't work with Nix 1.12 on NixOS
Date: Fri, 10 Nov 2017 03:38:56 +0000
Message-ID: <28768.c343366141@nixpkgs.nixlore.dev>
In-Reply-To: <28768@nixpkgs.nixlore.dev>
References: <28768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28768#issuecomment-343366141
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost there, but somehow the timestamps are all coming out as 2 instead of 1 if I do the obvious thing with `faketime`: https://github.com/lkl/linux/issues/393
