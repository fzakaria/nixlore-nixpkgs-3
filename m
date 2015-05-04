From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package IDs on http://hydra.cryp.to don't seem to match those from nixos.org
Date: Mon, 04 May 2015 11:48:38 +0000
Message-ID: <7679.c98685776@nixpkgs.nixlore.dev>
In-Reply-To: <7679@nixpkgs.nixlore.dev>
References: <7679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7679#issuecomment-98685776
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For that last log, yes, probably… See last comment on https://ghc.haskell.org/trac/ghc/ticket/4012 which shows a specialisation issue (found by @bennofs ). I had no time to investigate since I was informed about it but it seems really bad to me… I was already hit by it in practice too. There is no sane workaround AFAIK.
