From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Tue, 13 Aug 2019 07:31:51 +0000
Message-ID: <53734.c520723252@nixpkgs.nixlore.dev>
In-Reply-To: <53734@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#issuecomment-520723252
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better yet, just patch the Makefile to use `clang` instead. The Makefile even has a comment indicating that you should adjust it to use your preferred ANSI C compiler.
