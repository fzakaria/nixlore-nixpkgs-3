From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Wed, 16 Oct 2019 05:04:24 +0000
Message-ID: <69175.c542516491@nixpkgs.nixlore.dev>
In-Reply-To: <69175@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#issuecomment-542516491
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got all that fixed, but there's yet another issue.
Lokinet cannot use `/dev/net/tun` unless it's as the root user, regardless of combinations of capabilities and other things.
I'm at a loss, not sure what to do.
