From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miniupnpc_2: 2.1 -> 2.1.20190408, miniupnpd: 2.1 -> 2.1.20190502
Date: Sun, 12 May 2019 19:43:09 +0000
Message-ID: <61363.c491623335@nixpkgs.nixlore.dev>
In-Reply-To: <61363@nixpkgs.nixlore.dev>
References: <61363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61363#issuecomment-491623335
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Nope, no reason why the test is using miniupnpc 1. I wasn't aware of the 2. Apparently there was a reason to switch to switch nixpkgs' `miniupnpc` to version 1 and let version 2 reside under `miniupnpc_2`. See https://github.com/NixOS/nixpkgs/commit/53b059ade536f7e9b238abb4d68eaa5bee2c31f1

That said, this PR looks good to me :+1:
