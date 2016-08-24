From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Wed, 24 Aug 2016 19:26:00 +0000
Message-ID: <15906.c242180158@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-242180158
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh It is a step in the right direction, but it doesn't help against incorrect configuration. You still need to rollback to a previous configuration manually if you have noticed that Nginx failed to load.

That said, if this were to be implemented in Nixpkgs, the port(s) can now be derived from the vhost options.
