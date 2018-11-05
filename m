From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gsasl doesn't build on Darwin (and previous build seems to have been impure?)
Date: Mon, 05 Nov 2018 17:05:55 +0000
Message-ID: <49790.c435953496@nixpkgs.nixlore.dev>
In-Reply-To: <49790@nixpkgs.nixlore.dev>
References: <49790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49790#issuecomment-435953496
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gsasl was failing, but I believe it was fixed in 8bae7d328e072901386ff1bb255b56484a606ee1. I wouldn't think it had anything to do with coreutils. Most likely it's just a random error here.

https://hydra.nixos.org/job/nixpkgs/trunk/gsasl.x86_64-darwin

As for you question, though, most likely it is some discrepency between macOS versions. Hydra machines should be on 10.12 still and lots of tests like these will sometimes break randomly.
