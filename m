From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal GHC 7.8.2 nix expression fails on OS X (hscolour has problems)
Date: Mon, 30 Jun 2014 13:54:52 +0000
Message-ID: <3129.c47533903@nixpkgs.nixlore.dev>
In-Reply-To: <3129@nixpkgs.nixlore.dev>
References: <3129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3129#issuecomment-47533903
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to your build log, the Nix build finds haddock version 0.14.0, which is ancient. Apparently, the haddock binary that comes with the Darwin version of GHC is broken. We've had this issue reported by other people before, but I don't think anyone figured out what causes this, I'm afraid.
