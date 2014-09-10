From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpwn is broken in master on darwin
Date: Wed, 10 Sep 2014 13:11:49 +0000
Message-ID: <4019.c55112426@nixpkgs.nixlore.dev>
In-Reply-To: <4019@nixpkgs.nixlore.dev>
References: <4019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4019#issuecomment-55112426
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra builds derivation only for the platforms set in meta.platforms. For xpwn meta.platforms is not set, thus hydra does not build it. However I don't have access to a darwin machine so I cannot help with the xpwn problem.
