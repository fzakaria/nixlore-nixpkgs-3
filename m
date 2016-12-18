From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepass: no way to install plugins
Date: Sun, 18 Dec 2016 12:33:05 +0000
Message-ID: <15514.c267818723@nixpkgs.nixlore.dev>
In-Reply-To: <15514@nixpkgs.nixlore.dev>
References: <15514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15514#issuecomment-267818723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ @mirrexagon The Keepass RPC plugin and the Firefox add-on seemingly must match version, otherwise the setup message shows up and they cannot communicate. The add-on is obviously not managed via nixpkgs, so it gets broken without a warning after add-on channel gets upgraded. E.g. I just created a PR for 1.6.4, as it stopped working for me.

It'd be great if there was a way of either documenting this, bringing that to users' attention, or automatizing version upgrades.
