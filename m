From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django project error
Date: Tue, 23 May 2017 18:35:56 +0000
Message-ID: <3134.c303492438@nixpkgs.nixlore.dev>
In-Reply-To: <3134@nixpkgs.nixlore.dev>
References: <3134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3134#issuecomment-303492438
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a `git bisect` and tracked down the bad commit as 85a87f5155f66dbdfcdb9869f4bd4f2a10fe8e2c.

Try doing _that_ with other distribution tools.
