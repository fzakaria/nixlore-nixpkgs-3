From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Wed, 11 Sep 2019 19:46:01 +0000
Message-ID: <68321.c530536686@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#issuecomment-530536686
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @wd15! I've just duplicated as suggested to keep things simple.

I've also checked that the other python package that depends on sanic (`pytest-sanic`, in addition to `datasette`) at least builds with these changes.
