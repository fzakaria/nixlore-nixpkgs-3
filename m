From: "aantron" <aantron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: use independent source from lwt
Date: Wed, 08 Jan 2020 23:12:03 +0000
Message-ID: <77182.c572302809@nixpkgs.nixlore.dev>
In-Reply-To: <77182@nixpkgs.nixlore.dev>
References: <77182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77182#issuecomment-572302809
X-GitHub-Login: aantron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this is a vanishing issue. It was actually my preference to also take `lwt_ppx` and `lwt_react` out of the repo :) `lwt_ppx` should gradually become less important with the new `let+` syntax and/or eventual support for algebraic effects, and then we will probably split it off. As for `lwt_react`, I'll probably just argue again to remove it, on the basis of how few issues it generates.

Thanks for the links!
