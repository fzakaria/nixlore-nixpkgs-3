From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clasp-common-lisp
Date: Tue, 13 Apr 2021 16:24:30 +0000
Message-ID: <47158.c818869630@nixpkgs.nixlore.dev>
In-Reply-To: <47158@nixpkgs.nixlore.dev>
References: <47158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47158#issuecomment-818869630
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c i'm planning to play around with clasp on nixos, and considering updating the nix package.

but before i get into it, a question: why did you move the fetching of the dependencies into the nix package, instead of just leaving it for `./waf configure` to fetch them? is this necessary? if not necessary, then is it worth it? this way each update of clasp requires a substantial copy-pasting from the `wscript`...
