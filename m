From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Z3 dependency for Cryptol REPL users
Date: Sat, 10 Sep 2016 18:53:47 +0000
Message-ID: <18490.c246129160@nixpkgs.nixlore.dev>
In-Reply-To: <18490@nixpkgs.nixlore.dev>
References: <18490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18490#issuecomment-246129160
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I'm not sure, I'm trying to learn Cryptol for the first time :)

Based on the codebase it looks like the REPL has a hard-coded dependency on Z3, but the rest of the library seems to have pluggable solvers via SBV.
See:
- https://github.com/GaloisInc/cryptol/blob/a048690e3aa233ec4d12608a761994b18dff1e33/src/Cryptol/REPL/Monad.hs#L701
- https://github.com/GaloisInc/cryptol/blob/a048690e3aa233ec4d12608a761994b18dff1e33/cryptol/Main.hs#L203
