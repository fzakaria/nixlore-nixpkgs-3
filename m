From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc863 add haskellCompilerName and doc output
Date: Sat, 23 Mar 2019 16:01:42 +0000
Message-ID: <58114.r218044748@nixpkgs.nixlore.dev>
In-Reply-To: <58114@nixpkgs.nixlore.dev>
References: <58114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58114#pullrequestreview-218044748
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not give users the impression that pre-built binary compilers ought to be used just like the real ones. That compiler is supposed to bootstrap `ghc-8.6.3` and not much else.

:-1:
