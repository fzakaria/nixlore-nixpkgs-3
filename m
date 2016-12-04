From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc + LaTeX? Compose/sequence derivations?
Date: Sun, 04 Dec 2016 18:47:56 +0000
Message-ID: <20887.c264722279@nixpkgs.nixlore.dev>
In-Reply-To: <20887@nixpkgs.nixlore.dev>
References: <20887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20887#issuecomment-264722279
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this derivation converts the md to a tex. How do I then use pdflatex to convert it to a pdf? In other words, if I have one derivation that converts md -> tex, and another derivation that converts tex -> pdf, can I somehow make a derivation that does both in sequence?
