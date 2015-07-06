From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs broken?
Date: Mon, 06 Jul 2015 19:49:12 +0000
Message-ID: <8663.c118976600@nixpkgs.nixlore.dev>
In-Reply-To: <8663@nixpkgs.nixlore.dev>
References: <8663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8663#issuecomment-118976600
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spl, please report the attoparsec bug upstream.

ghcjs builds fine on Linux: http://hydra.nixos.org/job/nixpkgs/trunk/haskell.compiler.ghcjs.x86_64-linux. On Darwin, there appears to be a problem in recent versions: http://hydra.nixos.org/job/nixpkgs/trunk/haskell.compiler.ghcjs.x86_64-darwin.
