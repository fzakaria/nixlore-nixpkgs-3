From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foliate: init at 1.5.3
Date: Fri, 19 Jul 2019 03:39:55 +0000
Message-ID: <64536.r263998794@nixpkgs.nixlore.dev>
In-Reply-To: <64536@nixpkgs.nixlore.dev>
References: <64536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64536#pullrequestreview-263998794
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems development has moved quickly since you've opened this.

https://github.com/johnfactotum/foliate/releases/tag/1.5.0

To adapt to that release you probably should add `espeak` and use `wrapPython` to patch
the python module included.
