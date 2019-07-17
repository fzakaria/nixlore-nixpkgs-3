From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Wed, 17 Jul 2019 01:42:44 +0000
Message-ID: <60436.c512067138@nixpkgs.nixlore.dev>
In-Reply-To: <60436@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#issuecomment-512067138
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the trick about `DynamicUser` is that `/var/lib/tiddlywiki` *actually* maps to `/var/lib/private/tiddlywiki`. Your credentials file example *may* need some tweaking.
