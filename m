From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add ghcForStatic
Date: Mon, 07 Jul 2014 09:41:44 +0000
Message-ID: <3194.c48158734@nixpkgs.nixlore.dev>
In-Reply-To: <3194@nixpkgs.nixlore.dev>
References: <3194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3194#issuecomment-48158734
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't GHC refer unconditionally to a static-linking-enabled version of GMP? I mean, having those additional *.a files lying around doesn't cost much, right? It seems okay to just hard-code that variant instead of introducing yet another different flavor of the GHC compiler.
