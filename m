From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure: 1.8.0 -> 1.9.0.273, new tools!
Date: Sat, 16 Dec 2017 16:49:52 +0000
Message-ID: <32695.c352194969@nixpkgs.nixlore.dev>
In-Reply-To: <32695@nixpkgs.nixlore.dev>
References: <32695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32695#issuecomment-352194969
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej 

> clj does not work when rlwrap is not available in PATH and #32527 has fixed that, but I don't mind if we don't because the error message is clear (“Please install rlwrap for command editing or use "clojure" instead.”), the dependency is optional and it introduces dependencies absent from the clojure closure (readline and ncurses).

What if we move `clj` to a separate derivation (or output)?
