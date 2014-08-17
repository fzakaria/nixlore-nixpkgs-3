From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell jailbreak script is inserting invalid type fields
Date: Sun, 17 Aug 2014 08:07:39 +0000
Message-ID: <3638.c52416192@nixpkgs.nixlore.dev>
In-Reply-To: <3638@nixpkgs.nixlore.dev>
References: <3638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3638#issuecomment-52416192
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the order events, I was not able to add a `preConfigure` script to just patch this temporarily.  Is it worth adding a fix for this to the cabal builder, to allow jailbreaking 7.6.3-built packages?
