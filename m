From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-phoenix{,-canary,-development,-ptb,-stable}: init
Date: Fri, 11 Dec 2026 20:35:28 +0000
Message-ID: <600743.r6306113976@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#pullrequestreview-6306113976
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203528.fMWJj9mq_vfi88uhFYasL_WH11Bzcy5JMEuDXHQoNmY@z>

Approved.

I've tested it, works well. Also, since it's being rolled out to Nitro users and (new) users who haven't claimed a Nitro free trial yet, I think getting this out as discord-phoenix makes more sense. I would rather not have the legacy discord reach a new stable release tho, discord-phoenix should be the default pkgs.discord as soon as possible. It sounds to me like discord will make the new client the default in less than a month and the legacy client would likely be dropped pretty fast.

Reviewed-by: lzcunt <lzcunt@users.noreply.github.com>
