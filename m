From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm-format fails to install alongside elm (darwin)
Date: Wed, 19 Dec 2018 08:43:40 +0000
Message-ID: <52118.c448514256@nixpkgs.nixlore.dev>
In-Reply-To: <52118@nixpkgs.nixlore.dev>
References: <52118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52118#issuecomment-448514256
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looks darwin-specific, via https://github.com/NixOS/nixpkgs/blob/3504cfea6b0f6372df81bd62bb623fa0c3751a18/pkgs/development/haskell-modules/generic-builder.nix#L299
