From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: patch away alembic dependency
Date: Thu, 23 May 2019 18:57:59 +0000
Message-ID: <59519.c495343071@nixpkgs.nixlore.dev>
In-Reply-To: <59519@nixpkgs.nixlore.dev>
References: <59519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59519#issuecomment-495343071
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually confirmed that mautrix-telegram.alembic is able ot create a sqlite database that is usable by mautrix-telegram. Is there anything else you'd suggest to test?

I think doing `alembic upgrade head` would be the only thing to test. 

But now I'm thinking, how is a user going to know that they need to use `mautrix-telegram.alembic`?
Also will hydra cache `mautrix-telegram.alembic`?
