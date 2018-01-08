From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript-0.11.7 fails to compile on unstable (dependencies)
Date: Mon, 08 Jan 2018 11:51:29 +0000
Message-ID: <33355.c355946820@nixpkgs.nixlore.dev>
In-Reply-To: <33355@nixpkgs.nixlore.dev>
References: <33355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33355#issuecomment-355946820
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, but how do I install the working purescript compiler? I have pulled the latest nixpkgs containing the fix, but ``nix-env -f . -iA purescirpt`` still fails with the same error.

Btw. psc-package chokes on the turtle (==1.3.*) dependency.
