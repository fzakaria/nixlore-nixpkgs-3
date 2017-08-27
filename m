From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang++ wrapper does not add standard header
Date: Sun, 27 Aug 2017 18:21:28 +0000
Message-ID: <28604.c325215328@nixpkgs.nixlore.dev>
In-Reply-To: <28604@nixpkgs.nixlore.dev>
References: <28604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28604#issuecomment-325215328
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Yet again, it seems something is wrong with `CXXSTDLIB_*. (Déjà vu of https://github.com/NixOS/nixpkgs/pull/26474!)

How are you getting access to clang? `nix-shell`. `nix-env`, something else? Right now there is no use of those env vars in the trace you uploaded, just `add-flags boilerplate collecting it. That seems odd.
