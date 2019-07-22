From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 22 Jul 2019 18:11:56 +0000
Message-ID: <60788.c513894291@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513894291
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never used such a module that creates a database for me by default. Thanks for explaining how some modules do it @aanderse! I see how this would be a good addition, but is it actually required for all new modules? I know a number of modules that don't set up all required services. If it is not a requirement, I would like to add support for `database.createLocally` later.
