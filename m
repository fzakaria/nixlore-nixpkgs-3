From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.re: 1.7.1 -> 1.7.3
Date: Mon, 25 Jun 2018 12:05:52 +0000
Message-ID: <42551.c399928318@nixpkgs.nixlore.dev>
In-Reply-To: <42551@nixpkgs.nixlore.dev>
References: <42551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42551#issuecomment-399928318
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But after looking at the log of the failed darwin build above, the original failure is in `llvm_38` which is a dependency of `bap` so it is probably not related to this PR.
