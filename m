From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: init at 0.36
Date: Sun, 29 Sep 2019 20:27:11 +0000
Message-ID: <69864.c536338154@nixpkgs.nixlore.dev>
In-Reply-To: <69864@nixpkgs.nixlore.dev>
References: <69864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69864#issuecomment-536338154
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, fixed one error, another opened: When I try to run Friture, I get a Qt error à la `Could not find the Qt platform plugin "xcb" in ""`. I think I cleaned up some of my system packages, and somewhere there I had `qtbase` installed (and now not anymore).
