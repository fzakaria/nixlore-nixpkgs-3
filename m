From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: attempting to install ocamlbuild via opam fails
Date: Mon, 16 Jul 2018 00:08:23 +0000
Message-ID: <43545.c405128395@nixpkgs.nixlore.dev>
In-Reply-To: <43545@nixpkgs.nixlore.dev>
References: <43545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43545#issuecomment-405128395
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I wasn't aware of the trick of running opam install in a nix-shell; that fixed it for me; thanks!
