From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 11 Apr 2019 10:19:00 +0000
Message-ID: <59211.c482057043@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#issuecomment-482057043
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>     * In the long-term I'd like to see some kind of `services.matrix-bridges` module where one can configure several bridges for different chat protocols.  I guess that right now it should be possible to create some kind of "abstract" module that can be used for `mautrix-whatsapp` and `mautrix-telegram`, but not sure if that's out of scope here.
I start mautrix-telegram service too. I don't know exactly what you want to do ... Something like a json file with a set of configuration for all matrix's bridge ?
