From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package build fails: too many directories
Date: Fri, 11 Sep 2015 23:47:29 +0000
Message-ID: <9707.c139688092@nixpkgs.nixlore.dev>
In-Reply-To: <9707@nixpkgs.nixlore.dev>
References: <9707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9707#issuecomment-139688092
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not appear to be related to 8f33b8c. I just reproduced it running OS X 10.11 GM on  master with 862900e reverted, and I'm running into the same problem, now with coreutils instead of findutils.

It's possible this is a 10.11 bug.
