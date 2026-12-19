From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Sat, 19 Dec 2026 14:43:08 +0000
Message-ID: <408590.r6424258241@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#pullrequestreview-6424258241
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219144308.gHvghEkDObxcp6xOASVyQGgd09qRJGftkxL0r_9RHnA@z>

Changes requested.

Thanks for your contribution!

First, please rebase and fix the merge conflicts. I see there's a newer version of the program now, so please use that.

Second, please replace the use of `rec` with `finalAttrs`. You can find many examples in the tree to follow. Also, please remove `with lib;` on meta blocks. It's best practice to scope those down instead of inheriting for the whole meta block.

Finally, descriptions can't start with an article, so please remove 'A' from them.
