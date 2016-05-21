From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix Man command
Date: Sat, 21 May 2016 16:50:56 +0000
Message-ID: <15590.c220788302@nixpkgs.nixlore.dev>
In-Reply-To: <15590@nixpkgs.nixlore.dev>
References: <15590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15590#issuecomment-220788302
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize, I see that the contribution section of the manual asks not to lean on Travis as much as I did.  That said, I've now tested the dependent builds with nox locally (nixos x64).  Do I understand right that this build failed only because it couldn't download a substitution?

e: ah, never mind, it fixed itself.
