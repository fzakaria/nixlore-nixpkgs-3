From: "emersion" <emersion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove wlroots and rootston
Date: Wed, 04 Apr 2018 00:08:50 +0000
Message-ID: <38344.c378438151@nixpkgs.nixlore.dev>
In-Reply-To: <38344@nixpkgs.nixlore.dev>
References: <38344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38344#issuecomment-378438151
X-GitHub-Login: emersion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem is that our API is breaking a lot and we don't want to provide any kind of API stability (yet). We really don't want to be locked with an API on a specific platform. That's why in the meantime we ask developers to install it themselves.
