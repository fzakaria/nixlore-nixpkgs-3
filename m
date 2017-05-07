From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Adding some Jane Street packages at version 0.9 (in progress)
Date: Sun, 07 May 2017 09:12:28 +0000
Message-ID: <25534.c299692235@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534#issuecomment-299692235
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Just found out while adding package `core_kernel` at version 0.9 that you had already added package `base` and a few others at version 0.9. Though, you are not testing for OCaml version >= 4.03.
About the file organization I wonder where this is going, since some Jane Street packages are in `ocaml-modules/` and some others are in sub-directory `janestreet/` (the most recent version being found indifferently in one or the other).
