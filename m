From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clasp-common-lisp
Date: Tue, 13 Apr 2021 20:44:59 +0000
Message-ID: <47158.c819040489@nixpkgs.nixlore.dev>
In-Reply-To: <47158@nixpkgs.nixlore.dev>
References: <47158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47158#issuecomment-819040489
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c oh, right, i see. i'm relatively new to nix.

we'll see, maybe i can convert the clasp build system and devs to rely on nix, and then there's no need for the double book keeping. clasp would greatly benefit from a local nix cache anyway, sometimes they need a patched LLVM...

i'll proceed with the update and open a PR eventually.
