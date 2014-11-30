From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] almir: pin the sqlalchemy version used by zope.sqlalchemy to 8
Date: Sun, 30 Nov 2014 16:23:51 +0000
Message-ID: <5189.c64990355@nixpkgs.nixlore.dev>
In-Reply-To: <5189@nixpkgs.nixlore.dev>
References: <5189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5189#issuecomment-64990355
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because of `--old-and-unmanaged` flag we're using. Having both sqlalchemy versions in the dependency tree is really dangerous. Hopefully we can fix this soon with wheels. Merging for the time being.
