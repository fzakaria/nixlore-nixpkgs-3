From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Fri, 02 Feb 2018 02:31:36 +0000
Message-ID: <32344.c362467388@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-362467388
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pgloader’s circular dependency is resolved in the latest quicklisp dist. I’m going to just try updating the quicklisp distinfo and reruning quicklisp-to-nix.
