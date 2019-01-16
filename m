From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update ncurses
Date: Wed, 16 Jan 2019 06:50:33 +0000
Message-ID: <53942.r192992687@nixpkgs.nixlore.dev>
In-Reply-To: <53942@nixpkgs.nixlore.dev>
References: <53942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53942#pullrequestreview-192992687
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks good, but the commit msg doesn't match the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes).

Also since this causes such a large rebuild the change should be delivered to `staging`.
This particular issue might be of interest if you're not sure how to do this https://github.com/NixOS/nixpkgs/issues/48491.
