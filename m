From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: patch away alembic dependency
Date: Thu, 30 May 2019 09:01:11 +0000
Message-ID: <59519.c497259577@nixpkgs.nixlore.dev>
In-Reply-To: <59519@nixpkgs.nixlore.dev>
References: <59519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59519#issuecomment-497259577
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As announced, I'll merge this now. It's been approved by a collaborator and got a thumbs-up from the  package maintainer. Also, `recurseIntoAttrs` is now used to get a prebuilt `mautrix-telegram.alembic` from Hydra.
