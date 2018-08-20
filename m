From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.18 -> 1.19.1
Date: Mon, 20 Aug 2018 14:54:48 +0000
Message-ID: <41848.c414345244@nixpkgs.nixlore.dev>
In-Reply-To: <41848@nixpkgs.nixlore.dev>
References: <41848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41848#issuecomment-414345244
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill 1.19.2 just came out I see an update.nix.
> Not sure how it's supposed to be run but here are some info:

That's exactly what it does--just informs an update is available and lists new hashes.  Requires a bit of manual work to actually change the expression.

Unfortunately I'm not optimistic that this does anything not in the various 1.19.2 beta's--and indeed updating to 1.19.2 doesn't seem to fix things for us.

Folks elsewhere say that we wouldn't experience crashes if we wrapped with 5.10 Qt instead of 5.11,
or perhaps using the bundled libraries.  I feel like this has gone back-and-forth a few times, I'm not sure anymore what the "recommended" route is, but perhaps worth trying it to get things working again.

Additionally it looks like we are repackaging the debian package, not the "generic" package--may be worth revisiting that as well.
