From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Wed, 21 Feb 2018 18:56:21 +0000
Message-ID: <34576.c367432243@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-367432243
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially solved by #35285 , but for full `racket` to build, I need to find why `pkgs/racket-doc/scribblings/reference/reference.scrbl` fails.
