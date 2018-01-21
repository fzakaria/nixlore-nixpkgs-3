From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: init at 0.5.0
Date: Sun, 21 Jan 2018 23:13:57 +0000
Message-ID: <34096.c359290405@nixpkgs.nixlore.dev>
In-Reply-To: <34096@nixpkgs.nixlore.dev>
References: <34096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34096#issuecomment-359290405
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproed locally with clang. I'll submit a PR upstream.

However, curious what the general policy is for things like these. Other than of course preferring to make upstream portable, would the strategy be to let it go in and not work on darwin? Or change the platform to just include linux? Or go ahead and provide patches in nix?
