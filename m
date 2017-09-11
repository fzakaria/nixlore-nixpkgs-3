From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Mon, 11 Sep 2017 17:41:19 +0000
Message-ID: <27319.c328603684@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-328603684
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp

> @cstrahan Thanks for your examples, but that does not change my mind on refusing these changes.

I don't see where you answered my questions; they weren't rhetorical.

I feel like we're putting in an disproportionate amount of effort in communication here: we've provided illustrative example code, real world uses cases, and have tried to pin down a common vernacular to disambiguate some of the subtleties of both the problem space in general and this particular solution. At least to me, it would appear that your responses could be summarized as "I don't like how X solves problem Y", where neither X nor Y seem to describe the solution nor problem, respectively.

For your criticism of this PR to be constructive, you'll need to

* Convince us that you understand what we perceive to be the problem.
* If you disagree with what we perceive as the underlying problem, that's fine, but as per the previous bullet, you'll need to first convince us that you understood our position; then a description of what you perceive to be the true problem may follow.
* Provide sample code demonstrating at least what the surface API should look like, and what laws/invariants should hold. In addition, an example usage of your proposed alternative API should be given that clearly demonstrates that it meets the needs of the use cases we've put forward. I would suggest the `haskellPackages` use in `reflex-frp` *and* the use of `overridePackage` described in https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315500024 at minimum.

It's quite possible that this PR could be improved, and it would be awesome if your feedback could help us get there. However, at the moment, it feels like all we're managing to do is go around in circles.
