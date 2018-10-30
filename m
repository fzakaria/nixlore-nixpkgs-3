From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: enable parallel building of GHC on aarch64.
Date: Tue, 30 Oct 2018 02:40:53 +0000
Message-ID: <48446.c434151258@nixpkgs.nixlore.dev>
In-Reply-To: <48446@nixpkgs.nixlore.dev>
References: <48446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48446#issuecomment-434151258
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco Does it always panic? I was under the impression that it sometimes just hangs indefinitely. `tmobile` on the GHC Trac, who originally filed the issue (https://ghc.haskell.org/trac/ghc/ticket/15449), lists one of the manifestations as, "Compiler process sleeps indefinitely."

(*edit* Oh, perhaps @TravisWhitaker is `tmobile` ;)
