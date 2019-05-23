From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: patch away alembic dependency
Date: Thu, 23 May 2019 18:46:26 +0000
Message-ID: <59519.c495338811@nixpkgs.nixlore.dev>
In-Reply-To: <59519@nixpkgs.nixlore.dev>
References: <59519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59519#issuecomment-495338811
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I have to admit that I didn't read the thread when this was packaged initially, this is actually the result of something I used to have in an overlay in my deployment repo that seemed useful to upstream :)

> Perhaps initial-setup should be tested though.

I actually confirmed that `mautrix-telegram.alembic` is able ot create a sqlite database that is usable by `mautrix-telegram`. Is there anything else you'd suggest to test?
