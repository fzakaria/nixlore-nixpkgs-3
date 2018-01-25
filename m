From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addPassthru: fix argument order
Date: Thu, 25 Jan 2018 01:30:54 +0000
Message-ID: <34245.c360331545@nixpkgs.nixlore.dev>
In-Reply-To: <34245@nixpkgs.nixlore.dev>
References: <34245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34245#issuecomment-360331545
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to raise another issue, although I don't want it to hold up merging this: The todo comment says that `addPassthru` should be removed in 18.03. Isn't that premature? Shouldn't the deprecation make it into a release first, and then we remove it in 18.09? Not everyone uses unstable; users of stable releases should have a chance to see the deprecation warning rather than just having the rug pulled out from under them when they upgrade.
