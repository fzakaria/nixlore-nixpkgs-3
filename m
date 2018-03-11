From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Sun, 11 Mar 2018 10:53:27 +0000
Message-ID: <36785.c372106148@nixpkgs.nixlore.dev>
In-Reply-To: <36785@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#issuecomment-372106148
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's true. I think that the first option is the simpler and more understandable approach. Furthermore I think that having such configuration options available in a package, so a simple `override` is sufficient to modify your packages for your own needs.
However you might be right - we should discuss at first if it's worth adding more code to the derivation to achieve this :)
