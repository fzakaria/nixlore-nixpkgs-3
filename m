From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Malformed symbol table linking libiconv-osx
Date: Thu, 09 Jun 2016 01:01:37 +0000
Message-ID: <15335.c224775407@nixpkgs.nixlore.dev>
In-Reply-To: <15335@nixpkgs.nixlore.dev>
References: <15335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15335#issuecomment-224775407
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to manually pass `--with-gcc=clang` to whatever `Cabal` front-end you are using. The nixpkgs haskell infrastructure already does this.
