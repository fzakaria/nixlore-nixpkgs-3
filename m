From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Don't ignore ghc-options
Date: Sun, 14 Sep 2014 12:47:22 +0000
Message-ID: <4076.c55524495@nixpkgs.nixlore.dev>
In-Reply-To: <4076@nixpkgs.nixlore.dev>
References: <4076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4076#issuecomment-55524495
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think they are passed. You could try setting `buildTarget =  -v` in the Nix expression to make the build more verbose.
