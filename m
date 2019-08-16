From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: allow routes to overlap with other routes
Date: Fri, 16 Aug 2019 16:55:55 +0000
Message-ID: <66689.c522078353@nixpkgs.nixlore.dev>
In-Reply-To: <66689@nixpkgs.nixlore.dev>
References: <66689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66689#issuecomment-522078353
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc No worries! Just saw some large commits from you in this module.

FWIW, I've been using this on my machine for some time, and it seems to work.  In particular, my use case is that I am always connected via wireguard to my office and home networks, but I don't want to use wireguard to connect to whatever network I'm actually physically connected to.  This seems to achieve that.  I'm not sure how to test more thoroughly, though.
