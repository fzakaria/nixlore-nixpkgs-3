From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Tue, 26 Mar 2019 13:01:02 +0000
Message-ID: <56860.c476617579@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-476617579
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it would be cool if that env variable were set properly. The same flags that work for `cabal configure` also work for `cabal new-build` and `stack build`, if I'm not mistaken, so that would be pretty useful. Of course, the next best thing would  be an alias / function / whatever that writes those settings into a `cabal.project` or `stack.yaml` file, too,  so that users don't have to remember adding that variable to the command line every time. Any such improvement would be welcome.
