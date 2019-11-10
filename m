From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Sun, 10 Nov 2019 21:06:05 +0000
Message-ID: <73158.c552234021@nixpkgs.nixlore.dev>
In-Reply-To: <73158@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#issuecomment-552234021
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please create two separate expressions, one called `2.nix` for Python 2 and `default.nix` for Python 3.

What would be the best way to do that ? Do I setup most parameters in default.nix and then override in 2.nix, or do I put conditions in default.nix importing 2.nix ?
