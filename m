From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaxmlparser: 0.3.13 -> 0.3.15
Date: Sun, 12 May 2019 00:49:46 +0000
Message-ID: <61289.c491554968@nixpkgs.nixlore.dev>
In-Reply-To: <61289@nixpkgs.nixlore.dev>
References: <61289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61289#issuecomment-491554968
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears they removed a feature in this release appknox/pyaxmlparser@533942b. Are we sure that's good for stable?

Ouch, you're totally right, sorry! I just had a short look at the history to check if there are some interesting fixes, but totally missed that :/

I'll be more careful next time about that, even semver says about 0.x releases that "Anything may change at any time." (https://semver.org/#semantic-versioning-specification-semver)
