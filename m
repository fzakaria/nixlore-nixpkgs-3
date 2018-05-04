From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: build Setup.hs with a separate pkgdb
Date: Fri, 04 May 2018 17:27:29 +0000
Message-ID: <39735.c386670983@nixpkgs.nixlore.dev>
In-Reply-To: <39735@nixpkgs.nixlore.dev>
References: <39735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39735#issuecomment-386670983
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin I like this :). I, like @angerman, *want* more more derivations, but as https://github.com/NixOS/nixpkgs/issues/39646 shows @peti isn't yet on board either. This should be less controversial, yet also be a path towards more derivations as the same helpers can be reused in e.g. per-component derivations. So yeah, I think this is a net improvement while leaving all the doors open. Nice work :).
