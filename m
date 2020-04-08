From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch: add separate `emacs` output
Date: Wed, 08 Apr 2020 09:34:21 +0000
Message-ID: <84663.c610855951@nixpkgs.nixlore.dev>
In-Reply-To: <84663@nixpkgs.nixlore.dev>
References: <84663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84663#issuecomment-610855951
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you push the ref containing the example somewhere?

TBH @flokli [I don't care enough](https://discourse.nixos.org/t/could-weve-implemented-multi-output-packages-better/6597) in order to narrow it down, sorry :/. You can trigger the bug yourself by taking the derivation as in `master` and add a `"lib"` output.
