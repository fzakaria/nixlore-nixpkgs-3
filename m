From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Wed, 24 Apr 2019 10:23:43 +0000
Message-ID: <60151.r230017802@nixpkgs.nixlore.dev>
In-Reply-To: <60151@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#pullrequestreview-230017802
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First of all thanks a lot for upstreaming NixOS modules for Matrix bridges!

Aside from the comments below I have another concern about this: both `mautrix-whatsapp` and `mautrix-telegram` are more or less equal to configure (well, except for the `alembic` part here), so I'm still wondering if we can create a single module where you can deploy several bridges, similar to the approach taken for `services.prometheus.exporters` where you can deploy multiple prometheus exporters using the same abstration in the NixOS module.
