From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl3: fix build against recent openssl
Date: Fri, 25 Mar 2016 13:01:29 +0000
Message-ID: <14196.c201269840@nixpkgs.nixlore.dev>
In-Reply-To: <14196@nixpkgs.nixlore.dev>
References: <14196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14196#issuecomment-201269840
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a proprietary game, so I'm not sure what to do about it. The comment says it needs libcurl.3.so to run.

I'm personally not keen on investing too much effort into supporting unfree software. My preference is to delete the game and curl3 with it, but I suppose that is too extreme? Then again, the maintainer last committed to the repo in 2013 and nobody has touched the package since, except for incidental cleanups.
