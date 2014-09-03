From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-javalib, ocaml-sawja: removes wrong path to bash in configure scripts
Date: Wed, 03 Sep 2014 17:53:11 +0000
Message-ID: <3920.c54337654@nixpkgs.nixlore.dev>
In-Reply-To: <3920@nixpkgs.nixlore.dev>
References: <3920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3920#issuecomment-54337654
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is better to use patchShebangs?

We try not to use /bin/sh if an alternative solution exists…
