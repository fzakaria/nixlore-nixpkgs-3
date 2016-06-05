From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Sun, 05 Jun 2016 11:35:28 +0000
Message-ID: <15906.c223808192@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-223808192
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not have automatic rollback, or at least not without an option to opt out. For example, that would make it a pain to upgrade things like PostgreSQL, where you need to manually intervene and upgrade the data (which I'd consider a good thing, since it's more or less one-way and could be lossy).
