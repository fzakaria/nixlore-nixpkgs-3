From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] phpPackages: update php packages
Date: Mon, 22 Apr 2019 09:23:40 +0000
Message-ID: <59904.c485374224@nixpkgs.nixlore.dev>
In-Reply-To: <59904@nixpkgs.nixlore.dev>
References: <59904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59904#issuecomment-485374224
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is possible to merge by now, it also integrated #59926 by @aanderse.

What do you think?

For backporting the oci8 changes we should be able to cherry-pick it. No biggie that it's part of this PR I'd say.
