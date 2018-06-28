From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Manual fixes: users.extraUsers -> users.users
Date: Thu, 28 Jun 2018 22:08:20 +0000
Message-ID: <42746.c401188208@nixpkgs.nixlore.dev>
In-Reply-To: <42746@nixpkgs.nixlore.dev>
References: <42746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42746#issuecomment-401188208
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a lot of usages of`users.extraUsers`, which in theory should all be replaced to `users.users` - I wanted to start with docs first ;-)

I'm not sure about whether it's worth the effort to backport this to 18.03. Having not confusing docs might maybe be nice ;-)
