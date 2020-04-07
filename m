From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could the default hash value of `fetchGit` be something of the correct length?
Date: Tue, 07 Apr 2020 22:28:13 +0000
Message-ID: <84625.c610651470@nixpkgs.nixlore.dev>
In-Reply-To: <84625@nixpkgs.nixlore.dev>
References: <84625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84625#issuecomment-610651470
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> … if you don't pass a hash in first place, right?

That's right

> Do you want to file a PR changing this?

I'd like to know if this is a good change first.
One possible concern could be: "what if a file has a 000..000 hash?"
