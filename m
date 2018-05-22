From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: `compose` and `pipe` functions
Date: Tue, 22 May 2018 05:15:17 +0000
Message-ID: <38422.c390865462@nixpkgs.nixlore.dev>
In-Reply-To: <38422@nixpkgs.nixlore.dev>
References: <38422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38422#issuecomment-390865462
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`compose` should be fairly familiar for people from most language backgrounds.

`pipe` is also common terminology across [F#](https://en.wikibooks.org/wiki/F_Sharp_Programming/Higher_Order_Functions#The_.7C.3E_Operator), [OCaml](http://caml.inria.fr/pub/docs/manual-ocaml/libref/Pervasives.html#VAL%28|%3E%29), [Elixir](https://www.safaribooksonline.com/library/view/programming-elixir/9781680500530/f_0057.html), [Elm](https://edmz.org/design/2015/07/29/elm-lang-notes.html), [Julia](http://docs.julialang.org/en/release-0.4/stdlib/base/?highlight=|%3E#Base.|%3E), [Hack](https://docs.hhvm.com/hack/operators/pipe-operator), [LiveScript](http://livescript.net/#piping), the [tc39 proposal](https://github.com/tc39/proposal-pipeline-operator) and quite a few libraries for various languages, as well as UNIX pipes, although in most of these it's represented as the `|>` operator.

Happy to split these out if they're easier to consider in isolation.

Definitely agree that builtins would be optimal. If going that route, extending to `.` and `|>` operators would be beautiful, but I'm lazy and implementation here was trivial :)
