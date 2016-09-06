From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: @handle in lib/maintainers.nix must be a github username
Date: Tue, 06 Sep 2016 09:54:00 +0000
Message-ID: <18352.c244903973@nixpkgs.nixlore.dev>
In-Reply-To: <18352@nixpkgs.nixlore.dev>
References: <18352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18352#issuecomment-244903973
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have some in the community who don't like github's proprietary nature and submit patches via ML

Sure, those who're not registered on github can have a nickname they'd use somewhere else.

> sometimes your nick of choice isn't available/appropriate on github (e.g. eelco vs edolstra)

That's the unfortunate nature of primary keys, but you still a nickname on github. We could introduce an attribute set with github nicknames, but do we really want to maintain so much complexity and communication overhead? We'll end up with a hashmap of usernames for each contributor, that's plain insane.

Our platform for development NixOS is github. There's no way to deny that, we can just embrace it better.
