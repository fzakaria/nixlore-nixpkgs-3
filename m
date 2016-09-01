From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix ncurses compilation error
Date: Thu, 01 Sep 2016 16:16:39 +0000
Message-ID: <17842.c244131419@nixpkgs.nixlore.dev>
In-Reply-To: <17842@nixpkgs.nixlore.dev>
References: <17842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17842#issuecomment-244131419
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I tried just updating to Sage 7.3 (see https://github.com/listx/nixpkgs/tree/sage-update), and at one point it built OK, but it did not install any of the built binaries. I am not knowledgeable enough with Nix yet to continue debugging this. The main problem with Sage 7.3 is that the `make install` build rule has been removed upstream; see https://trac.sagemath.org/ticket/1792.
