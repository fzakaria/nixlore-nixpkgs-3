From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Mon, 06 Aug 2018 14:04:46 +0000
Message-ID: <31410.c410719286@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-410719286
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys,

is anyone willing to merge this, so that it will be part of 18.09? I could invest some more cleanup work if there is the need to. (i.e. adding the release note and resolve the conflicts). But it would be nice to get some affirmation that the work is not going to be lost because no one really has the time to merge this.

I just wanted to do version bumps for Cassandra and all this rebasing and cherry-picking just to be able to run the tests is a big pain in the as. So I guess we would rather maintain our own versions of this module internally.
