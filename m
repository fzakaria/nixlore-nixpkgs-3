From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cut off nixpkgs history
Date: Sun, 29 Jun 2014 11:30:54 +0000
Message-ID: <3126.c47451984@nixpkgs.nixlore.dev>
In-Reply-To: <3126@nixpkgs.nixlore.dev>
References: <3126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3126#issuecomment-47451984
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about using `git clone --depth <n>`?

**edit:** Also have a look at http://stackoverflow.com/a/21217267 if you're concerned whether a shallow clone is usable for development.
