From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nocrypto: 0.5.1 -> 0.5.3
Date: Fri, 18 Nov 2016 21:50:45 +0000
Message-ID: <20505.c261651194@nixpkgs.nixlore.dev>
In-Reply-To: <20505@nixpkgs.nixlore.dev>
References: <20505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20505#issuecomment-261651194
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that is right. The ocaml community that uses these libraries seems to be fast-moving currently, many are already using ocaml 4.04, so I don't think this is much of a problem.

But this is a general dilemma of ocamlPackages I'd suppose: Moving on with the development and offering stability. Especially because compiler updates break code, you end up with a “compatibility-matrix”…
