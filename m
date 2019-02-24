From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Sun, 24 Feb 2019 09:14:19 +0000
Message-ID: <52464.c466753274@nixpkgs.nixlore.dev>
In-Reply-To: <52464@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#issuecomment-466753274
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I changed the interpreter to Python 2 (turns out it has about half the startup time compared to Python 3)

I don't think that should be the motivation. Python 2 is EOL in 2020, so we should be migrating away from it. If someone doesn't care about it, then they should pick `python2` themselves.
