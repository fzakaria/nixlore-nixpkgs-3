From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] PHP maintainer team
Date: Wed, 29 Apr 2020 18:03:29 +0000
Message-ID: <85575.c621372005@nixpkgs.nixlore.dev>
In-Reply-To: <85575@nixpkgs.nixlore.dev>
References: <85575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85575#issuecomment-621372005
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Yes, one reason.

It would create horrible conflicts with the PHP refactor by @talyz. So I would rather rebase this one than he rebasing his changes.

But now I merged this (because I thought I was on his PR for a minute there) and then reverted this one to be able to merge his one without conflicts and will now rebase this one and make a new PR of it.
