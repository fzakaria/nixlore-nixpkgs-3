From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: remove runtime-wrapper
Date: Sat, 22 Dec 2018 06:18:01 +0000
Message-ID: <52635.c449548724@nixpkgs.nixlore.dev>
In-Reply-To: <52635@nixpkgs.nixlore.dev>
References: <52635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52635#issuecomment-449548724
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why pypy3 and not pypy2?

Removing the runtime wrapper seems like generally a good idea, but I don’t see what the path changes have to do with that, and disabling all the tests is disappointing—can we just set `LD_LIBRARY_PATH` while running the tests?
