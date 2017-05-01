From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luasec: Use old 0.6pre version for lua 5.1
Date: Mon, 01 May 2017 14:18:49 +0000
Message-ID: <25388.c298341155@nixpkgs.nixlore.dev>
In-Reply-To: <25388@nixpkgs.nixlore.dev>
References: <25388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25388#issuecomment-298341155
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks for the pointers!  I just (re-)tested 0.9.12, and it still fails.  I'm also getting different failures from those mentioned in the changelog (errors on client connections, not s2s).  Though it looks like https://hg.prosody.im/0.9/rev/decb657bc0a0 should have fixed the issue I'm seeing, and is in 0.9.12; I'll go ahead and dig deeper soon.

But this commit is pretty definitely not the answer, so I'll close it and try again once I figure it out.
