From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tamarin-prover doesn't compile: No instance for (Bin.Binary ZonedTime)
Date: Mon, 23 Sep 2019 17:02:28 +0000
Message-ID: <69292.c534190896@nixpkgs.nixlore.dev>
In-Reply-To: <69292@nixpkgs.nixlore.dev>
References: <69292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69292#issuecomment-534190896
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hackage.haskell.org/package/binary-orphans as of 1.0 no longer exports instances for `ZoneTimed` like it did before. We now need `binary-instances`. Ugh.

See https://hydra.nixos.org/build/98703924/nixlog/4 vs https://hydra.nixos.org/build/98551915/log
