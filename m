From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It takes two separate LLVM builds to build mesa
Date: Mon, 17 Sep 2018 04:19:45 +0000
Message-ID: <46768.c421887413@nixpkgs.nixlore.dev>
In-Reply-To: <46768@nixpkgs.nixlore.dev>
References: <46768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46768#issuecomment-421887413
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That also reminds me, we should check up on the status of `dsymutil` in LLVM proper. Perhaps by 6 or 7 it'll be worth just including in the stdenv, since I know that Apple's using the LLVM one now, but were taking ages to submit those patches back upstream.
