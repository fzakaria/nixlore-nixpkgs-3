From: "copy" <copy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opam wrapper causes 'opam env' to pollute user environment
Date: Mon, 25 May 2020 18:49:03 +0000
Message-ID: <73798.c633683115@nixpkgs.nixlore.dev>
In-Reply-To: <73798@nixpkgs.nixlore.dev>
References: <73798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73798#issuecomment-633683115
X-GitHub-Login: copy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that, as of version 2.0.0, opam comes with a built-in solver that is enabled by default, so at least aspcud could be removed (see https://opam.ocaml.org/doc/External_solvers.html).
