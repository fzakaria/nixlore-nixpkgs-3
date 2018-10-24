From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hmatrix-quadprog depends on unpackaged system library
Date: Wed, 24 Oct 2018 00:20:53 +0000
Message-ID: <48895.c432467605@nixpkgs.nixlore.dev>
In-Reply-To: <48895@nixpkgs.nixlore.dev>
References: <48895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48895#issuecomment-432467605
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged it, it's available as `QuadProgpp`. It now should just be made available to the hmatrix-quadprog Haskell package at generation time.
