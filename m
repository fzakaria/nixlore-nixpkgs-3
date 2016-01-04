From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Mon, 04 Jan 2016 14:40:32 +0000
Message-ID: <11817.c168694335@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-168694335
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heydojo Sorry, I was away from the computer where I was experiencing the issue during the holidays.

Thanks for letting me know about `fglrxinfo`, but I still think it is relevant that `glxinfo` segfaults since it means that other apps will have issues, too. For instance I cannot use HipChat with fglrx on NixOS, whereas it works just fine with the free radeon driver.

An app segfaulting is _not_ the expected behavior, even if it's not the tool you think should be used.
