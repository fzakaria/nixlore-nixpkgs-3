From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nettle: 3.2 -> 3.3
Date: Thu, 01 Dec 2016 14:24:12 +0000
Message-ID: <20793.c264185358@nixpkgs.nixlore.dev>
In-Reply-To: <20793@nixpkgs.nixlore.dev>
References: <20793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20793#issuecomment-264185358
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I messed up by not merging and backporting this patch yesterday. Unfortunately, we now have mass rebuilds building and this mass-rebuild to merge. Due to how critical the Firefox / torbrowser/ etc. patches are, I'm inclined to hold off on merging this until the next channel update in order to prioritize getting those out.
