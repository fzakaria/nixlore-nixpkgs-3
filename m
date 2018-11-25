From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiohttp: move idna-ssl into propogatedBuildInputs
Date: Sun, 25 Nov 2018 11:15:14 +0000
Message-ID: <51010.c441432732@nixpkgs.nixlore.dev>
In-Reply-To: <51010@nixpkgs.nixlore.dev>
References: <51010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51010#issuecomment-441432732
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/aio-libs/aiohttp/blob/0c54bef942a076ba4bee5b66e9ba5ba33b7a6176/setup.py#L94 for why it was included for Python<3.7 only.
I can build aiohttp just fine without so I don't get what the problem is.
