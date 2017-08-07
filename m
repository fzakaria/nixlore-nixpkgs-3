From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-common-config: Refactor, clean up
Date: Mon, 07 Aug 2017 21:28:51 +0000
Message-ID: <27949.c320785881@nixpkgs.nixlore.dev>
In-Reply-To: <27949@nixpkgs.nixlore.dev>
References: <27949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27949#issuecomment-320785881
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely, let me revert the change... The common config needs refactoring for sure, though. All those optionals floating around everywhere does not help its readability.

In the end, I would love to see #12158 revived and our builds adapted to it, let's ping @copumpkin
