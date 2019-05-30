From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport crashes on start with new Darwin stdenv
Date: Thu, 30 May 2019 14:29:48 +0000
Message-ID: <61596.c497350146@nixpkgs.nixlore.dev>
In-Reply-To: <61596@nixpkgs.nixlore.dev>
References: <61596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61596#issuecomment-497350146
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a simpler repro case. This happens when I try to build `emacsWithPackages` using `emacsMacport` and the melpa `lsp-haskell` Emacs pacakge:

https://gist.github.com/dhess/6437ae2a7976e877b7d2ab28ed70ffb8
