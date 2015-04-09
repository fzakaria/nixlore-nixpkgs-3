From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Export & Compare NixOS configurations.
Date: Thu, 09 Apr 2015 20:42:20 +0000
Message-ID: <7092.c91350931@nixpkgs.nixlore.dev>
In-Reply-To: <7092@nixpkgs.nixlore.dev>
References: <7092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7092#issuecomment-91350931
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize multiple `.nix` source layouts could result in the same derivation but don't think it's too concerning, if they result in the same output. It would of course be nice to be able to store all of them but it doesn't seem like the common case, and in general it seems fine to just store whichever inputs first created a given derivation if it's a lot easier.
