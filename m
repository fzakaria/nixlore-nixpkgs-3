From: "ichorid" <ichorid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.1.2 -> 7.4.0-exp1 (python 3)
Date: Wed, 22 Jan 2020 17:31:24 +0000
Message-ID: <74195.c577297942@nixpkgs.nixlore.dev>
In-Reply-To: <74195@nixpkgs.nixlore.dev>
References: <74195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74195#issuecomment-577297942
X-GitHub-Login: ichorid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bug report, guys! We're going to release 7.4 sometime next week. We deem it pretty stable after all the experimental releases. However, you should really wait until we're done with it, as one really important change regarding state/config directory handling is not implemented yet. Also, 7.5 is in the works and stable enough for testing now. It dumps Twisted in favour of Asyncio, adds Pathlib path handling, features complete package structure refactoring to adhere to Python standards, etc. Stay tuned!
