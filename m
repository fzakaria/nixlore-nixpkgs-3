From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to enable enableOfficialBranding on Firefox?
Date: Wed, 22 Nov 2017 03:40:52 +0000
Message-ID: <31843.c346234381@nixpkgs.nixlore.dev>
In-Reply-To: <31843@nixpkgs.nixlore.dev>
References: <31843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31843#issuecomment-346234381
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you do anything with their logo in public (my scenario is very careful about the actual logo being only touched in private), they must take some action (which can be publically demanding that you apply for a trademark license for your use case and granting this license as soon as you send them a detailed description of what you do and don't do).

If we distribute an _expression_ that enables official branding by default, even if the only _binary_ we distribute disables official branding, that is sufficiently public to demand a response. It's the equivalent of selling an unbranded laptop with an Apple (tm) sticker loose in the box (not on the laptop itself) and saying, "Well, I didn't sell it with the sticker attached, so it's not trademark infringement!" A court will probably not see it that way, and more importantly, Apple (Mozilla) will *fear* that a court will not see it that way.
