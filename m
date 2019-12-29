From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: enable __structuredAttrs
Date: Sun, 29 Dec 2019 18:26:48 +0000
Message-ID: <72074.c569530193@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074#issuecomment-569530193
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to cherry pick trivial fixes that work on master like https://github.com/NixOS/nixpkgs/commit/3cc957834bb4cd0626f2cf680e525eedbdf9e8f5 into master so that this easier to review?

Maybe even temporarily change `mkDerivation` on master to merge `env` into the derivation and cherry-pick the `env` fixes too.

And then rebase this onto master.
