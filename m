From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 27 May 2019 16:06:08 +0000
Message-ID: <59211.c496256420@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#issuecomment-496256420
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem like there's any movement on https://github.com/tulir/mautrix-appservice-go/issues/8, so I guess setting `LogsDirectory=mautrix-whatsapp` and configuring the logs to be written to `/var/log/mautrix-whatsapp` as in https://github.com/NixOS/nixpkgs/pull/59211#discussion_r280283658 seems to be right way to proceed for now.

We can change this once mautrix-whatsapp gains syslog support.
