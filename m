From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Fri, 09 Sep 2022 20:19:06 +0000
Message-ID: <79303.c1242421952@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1242421952
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so adding these to `NIX_CFLAGS_COMPILE` doesn't expose them to clangd. Adding them to CPATH does expose them to clangd as expected. Can someone point me towards where we are wrapping clangd so that it reads `NIX_CFLAGS_COMPILE` as described in https://nixos.wiki/wiki/C#Editor.2FIDE_integration?
