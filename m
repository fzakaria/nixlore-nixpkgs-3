From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser can not be download
Date: Sun, 28 May 2017 15:17:17 +0000
Message-ID: <26184.c304521318@nixpkgs.nixlore.dev>
In-Reply-To: <26184@nixpkgs.nixlore.dev>
References: <26184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26184#issuecomment-304521318
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you talking about the pre-built torbrowser bundle? If so, we could look into adding more urls to the expression. Perhaps I should revisit the decision to not build the bundle on hydra as well; I had not considered that those who need it the most might have the hardest time getting it.

Alternatively, I'd expect the from-source torbrowser package to work, if you can access the hydra cache.
