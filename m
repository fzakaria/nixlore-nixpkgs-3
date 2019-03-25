From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] evince: enable all features
Date: Mon, 25 Mar 2019 14:57:56 +0000
Message-ID: <58259.r218382892@nixpkgs.nixlore.dev>
In-Reply-To: <58259@nixpkgs.nixlore.dev>
References: <58259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58259#pullrequestreview-218382892
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've began work on getting [gnome 3.32](https://github.com/NixOS/nixpkgs/pull/57027/commits/8184c316fe8b6240b61d5832f336ad0a35f67e41) so this will conflict with that.

I don't see too much of a problem with this aside from enabling the nautilus plugin by default.
(nautilus isn't present everywhere this is used)

I'd also like to enable meson for this (that'll change all the flags).
