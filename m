From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rng-tools: 6.6 -> 6.7 and libp11: 0.4.9 -> 0.4.10
Date: Thu, 25 Apr 2019 02:46:24 +0000
Message-ID: <60142.c486499521@nixpkgs.nixlore.dev>
In-Reply-To: <60142@nixpkgs.nixlore.dev>
References: <60142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60142#issuecomment-486499521
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Why would you not have the error upfront with nix instead of during the
>   build?

By default all the various derivations are being passed in. You would have to go out of your way to *not* have them available and if you assume that the maintainer or submitter of a PR has done testing with and without a given option enabled, you don't really gain anything. Then the assets are just extra boiler plate code without any real value.
