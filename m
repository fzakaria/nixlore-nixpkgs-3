From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Wed, 15 Nov 2017 23:25:26 +0000
Message-ID: <31714.c344763324@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-344763324
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me too

I tried reproducing it, but `nix-build --option build-use-sandbox true ~/nix/sage-test -A sage` on the ref you specified is actually a noop (its already in my store). Do you know if its possible to force a rebuild?
