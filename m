From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 11 Apr 2019 16:03:55 +0000
Message-ID: <59211.c482176976@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#issuecomment-482176976
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I try to apply your suggestions. Is the RFC42 mandatory for now ?

RFC 42 isn't agreed upon yet, but it might some sense, and is surely better extendable than lines of text.

> How can I convert easily JSON in YAML config file ?

See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/influxdb.nix#L99 for an example.
