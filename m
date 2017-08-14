From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Compiler Testing
Date: Mon, 14 Aug 2017 02:37:03 +0000
Message-ID: <28247.c322087575@nixpkgs.nixlore.dev>
In-Reply-To: <28247@nixpkgs.nixlore.dev>
References: <28247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28247#issuecomment-322087575
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have a simple test for the Linux & Darwin bootstrap tools like this: 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/make-bootstrap-tools.nix#L275-L332

It only runs when building bootstrap tools though, which doesn't happen very often.
