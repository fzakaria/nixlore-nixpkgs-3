From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: follows upstream, use "sqlalchemy7" for lecagy
Date: Fri, 26 Feb 2016 08:21:09 +0000
Message-ID: <13448.c189158297@nixpkgs.nixlore.dev>
In-Reply-To: <13448@nixpkgs.nixlore.dev>
References: <13448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13448#issuecomment-189158297
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I maintained the overrides for legacy versions (`sqlalchemy7`, `sqlalchemy8` are defined as overrides of `sqlalchemy9`) which shall never be updated (only deleted). The main `sqlalchemy` is independant and can evolve on its own without impacting previous versions.
