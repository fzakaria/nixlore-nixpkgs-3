From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set MAIL to mailspool
Date: Thu, 26 Feb 2015 18:10:10 +0000
Message-ID: <6571.c76232036@nixpkgs.nixlore.dev>
In-Reply-To: <6571@nixpkgs.nixlore.dev>
References: <6571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6571#issuecomment-76232036
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although apparently the MAIL variable is, to paraphrase, "Old, deprecated, broken, and should die in a fire".

The symlink is the only safe way to do this, I guess? And/or configuring _each single MUA_ to know where to pick up its mail. I'll wait for @edolstra to comment.
