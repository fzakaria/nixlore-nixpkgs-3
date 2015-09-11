From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package build fails: too many directories
Date: Fri, 11 Sep 2015 23:16:28 +0000
Message-ID: <9707.c139684633@nixpkgs.nixlore.dev>
In-Reply-To: <9707@nixpkgs.nixlore.dev>
References: <9707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9707#issuecomment-139684633
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running OSX 10.11 GM, using master with 8f33b8c cherry-picked from staging, and I'm having the same problem with findutils.

This is really bad. I can't even delete the affected build directory because the path is too long.
