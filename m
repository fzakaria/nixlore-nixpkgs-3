From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add miscellaneous OCaml Packages
Date: Fri, 19 Jun 2015 17:19:57 +0000
Message-ID: <8291.c113580361@nixpkgs.nixlore.dev>
In-Reply-To: <8291@nixpkgs.nixlore.dev>
References: <8291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8291#issuecomment-113580361
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased my change on top of yours, removing the `optcomp` fix (since your `ocamlbuild` fix deals with it) and the `ulex` fix since you did that one too. Everything seems to build/run fine. (As checked by building #8293 against the new misc-ocaml).
