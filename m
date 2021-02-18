From: "Ekdohibs" <Ekdohibs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opam wrapper causes 'opam env' to pollute user environment
Date: Thu, 18 Feb 2021 18:22:29 +0000
Message-ID: <73798.c781544053@nixpkgs.nixlore.dev>
In-Reply-To: <73798@nixpkgs.nixlore.dev>
References: <73798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73798#issuecomment-781544053
X-GitHub-Login: Ekdohibs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is still present, and can cause other commands to fail because `$PATH` exceeds the maximum length for an environment variable; see https://github.com/ocaml/opam/issues/4553 .
