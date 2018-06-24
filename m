From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.plaid-python: init at 2.3.0
Date: Sun, 24 Jun 2018 20:09:29 +0000
Message-ID: <42530.c399783917@nixpkgs.nixlore.dev>
In-Reply-To: <42530@nixpkgs.nixlore.dev>
References: <42530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42530#issuecomment-399783917
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a while trying to patch upstream's `setup.py` to run the tests, but wasn't quite able to get there.  It looks like they just run their tests via their Makefile in travis instead of using the proper python packaging tests, so I've marked it as `doCheck = false;` with a comment.
