From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 qtModule can subtly break because of `src` and `version` being inherited.
Date: Sat, 08 Sep 2018 19:08:02 +0000
Message-ID: <46388.c419666056@nixpkgs.nixlore.dev>
In-Reply-To: <46388@nixpkgs.nixlore.dev>
References: <46388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46388#issuecomment-419666056
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like I mentioned on irc. There are a bunch of other examples in nixpkgs like https://search.nix.gsc.io/?q=version%20%5C%3F&i=nope&files=&repos=, and probably others. The convention of enable flags has the same problem, but I think it's safe to assume those are unique enough to avoid this problem.
