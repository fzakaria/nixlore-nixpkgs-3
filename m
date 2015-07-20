From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Buildbot is broken
Date: Mon, 20 Jul 2015 22:07:57 +0000
Message-ID: <8909.c123062999@nixpkgs.nixlore.dev>
In-Reply-To: <8909@nixpkgs.nixlore.dev>
References: <8909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8909#issuecomment-123062999
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh, wish they used alembic instead of sqlalchemy-migrate. We have to bump sqlalchemy as dependency, but most importantly start to use fixed point correctly in nix+python ecosystem
