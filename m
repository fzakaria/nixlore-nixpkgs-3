From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sat, 15 Jul 2017 00:38:10 +0000
Message-ID: <27344.c315496894@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-315496894
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This commit should be split. It does way more than "enabling darwin support". For instance, I don't like that it removes wrapping of the examples, because that breaks them.

I split the gnuradio commit for more clarity and reverted that specific change.

>For the remaining changes, please rebase/squash so that there is one logical change per commit.

I also reordered and split changes to dependencies of gnuradio to make the history more clear, in addition to rebasing on top of master.

Hopefully it helps! I apologize for dumping one large commit; I got too aggressive with squashing on my end
