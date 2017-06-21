From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Wed, 21 Jun 2017 12:38:13 +0000
Message-ID: <26021.c310065497@nixpkgs.nixlore.dev>
In-Reply-To: <26021@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#issuecomment-310065497
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've prepared a series of hacks that can be merged without changing any hashes on non-cygwin platforms.  I can put that in as a separate commit, and then revert it and PR the revert to staging.  Do you think that would be preferable to just merging this into stable?  Keep in mind I'll probably have a stream of similar changes as I rebase and get more packages working.
