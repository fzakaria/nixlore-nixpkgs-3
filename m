From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blitz: New package, version 0.10
Date: Fri, 21 Nov 2014 09:16:50 +0000
Message-ID: <5062.c63943972@nixpkgs.nixlore.dev>
In-Reply-To: <5062@nixpkgs.nixlore.dev>
References: <5062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5062#issuecomment-63943972
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The expression looks good and builds fine for me (chrooted NixOS). I suspect the travis builds are not chrooted, which can cause problems.

Might be, though it also builds fine on my non-chrooted Nix on openSUSE. Anyway, it's good to know that this is probably a travis issue.

> Do you plan to submit something that depends on it? When things are not regularly built by Hydra, they tend to break in time without people noticing.

Unfortunately not. But, I do intend to use this package for my own development projects regularly. So, in that sense I would notice when this package breaks.
