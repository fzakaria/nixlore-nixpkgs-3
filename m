From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rng-tools: 6.6 -> 6.7 and libp11: 0.4.9 -> 0.4.10
Date: Thu, 25 Apr 2019 02:26:43 +0000
Message-ID: <60142.rc278378526@nixpkgs.nixlore.dev>
In-Reply-To: <60142.rc278363382@nixpkgs.nixlore.dev>
References: <60142@nixpkgs.nixlore.dev> <60142.rc278363382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60142#discussion_r278378526
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -8,32 +8,43 @@
>    # Not sure if jitterentropy is safe to use for cryptography
>    # and thus a default entropy source
>  , jitterentropy ? null, withJitterEntropy ? false

Why would you not have the error upfront with nix instead of during the build?
So are you of the opinion we should only do this for large packages? Why not for small ones? What's the advantage?
Sorry, I don't quite understand what you're trying to say.
