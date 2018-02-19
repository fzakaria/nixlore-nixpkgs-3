From: "no-identd" <no-identd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: support Conda package manager
Date: Mon, 19 Feb 2018 14:19:17 +0000
Message-ID: <26245.c366706218@nixpkgs.nixlore.dev>
In-Reply-To: <26245@nixpkgs.nixlore.dev>
References: <26245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26245#issuecomment-366706218
X-GitHub-Login: no-identd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to crossreference this:
https://gitlab.com/pjotrp/guix-notes/blob/master/CONDA.org

It's not for Nix, obviously, but since guix & nix share some architectural similarities you might find it helpful.

Also, you might wish to know about some of the dependency hell issues conda projects face (the document I linked already kind of addresses that in part), see for example here: https://github.com/bioconda/bioconda-recipes/issues/2796
