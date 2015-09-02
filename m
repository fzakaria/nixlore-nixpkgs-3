From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Wed, 02 Sep 2015 09:28:09 +0000
Message-ID: <8705.c136996673@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-136996673
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's a better suggestion of getting a uniform naming scheme for ocaml modues? I mean a naming scheme where one doesn't have to guess whether it is underscore or dash and where simple scripts can operate on the module names. I wouldn't care about a consistent naming scheme if I wouldn't have run into trouble already with the current package names.

It seems to me as nixpkgs would be moving towards dashes, and so I used that for the ocaml names as well. Changing the names upstream does not really seem realistic, or?

It's correct that as of now not all ocaml module names are converted and so it might be still random and unpredictable. But as the old names are still available it should not matter too much. It's planed to rename the other ocaml modules step by step.
