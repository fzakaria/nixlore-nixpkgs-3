From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *** abort because of serious configure-time warning from Cabal
Date: Thu, 21 Dec 2017 19:00:46 +0000
Message-ID: <32586.c353430274@nixpkgs.nixlore.dev>
In-Reply-To: <32586@nixpkgs.nixlore.dev>
References: <32586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32586#issuecomment-353430274
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`containers` is a core package that is part of the GHC compiler. Building a non-trivial package with any version other than the one your compiler offers is very hard and may, in fact, be flat-out impossible. Therefore, Nix makes no attempt to provide an infrastructure that allows replacing core libraries.
