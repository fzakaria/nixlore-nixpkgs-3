From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distributed-process-platform: add package
Date: Sat, 08 Nov 2014 10:31:46 +0000
Message-ID: <4881.c62253114@nixpkgs.nixlore.dev>
In-Reply-To: <4881@nixpkgs.nixlore.dev>
References: <4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4881#issuecomment-62253114
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the file must be called `Setup.lhs` -- not `Setup.hs` -- because its a literal Haskell source. This should be fixed upstream, really.

You are right: the `--no-hyperlink-source` flag was broken in `cabal2nix`. Commit https://github.com/NixOS/cabal2nix/commit/8a695eb68020921cbf64c03217923d9b9284559c fixes that.
