From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 14 Apr 2014 15:45:31 +0000
Message-ID: <445.c40382045@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-40382045
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Apr 14, 2014 at 07:48:15AM -0700, Eelco Dolstra wrote:

> Unfortunately, Nix/Hydra won't be using ccache any time soon, because it's impure (the cache is a global shared variable, i.e. stateful)...

and so is the nix store, hashes linking inputs and outputs, no? :)

It should be like some kind of controlled impurity.
