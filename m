From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] More conservative SCC tagging for Haskell libraries
Date: Mon, 27 Aug 2018 16:39:47 +0000
Message-ID: <45677.r149788503@nixpkgs.nixlore.dev>
In-Reply-To: <45677@nixpkgs.nixlore.dev>
References: <45677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45677#pullrequestreview-149788503
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexbiehl, are there any use-cases where people would actually want profiling for `all-functions` rather than `exported-functions`? Or is the latter flag totally and unambiguously better than the former? I wonder because the authors of `ghc` and `Cabal` chose `all-functions` profiling as their default, and I have to assume there are reasons for that choice?
