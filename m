From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Wed, 05 Jun 2019 17:40:47 +0000
Message-ID: <60151.c499184004@nixpkgs.nixlore.dev>
In-Reply-To: <60151@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#issuecomment-499184004
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be achieved by using an environment file if mautrix-telegram supports configuration overrides through environment variables.

IIRC this is not possible. You have a single config file for everything and we'd have to patch the bridge accordingly. This is more or less the same problem as in the corresponding `mautrix-whatsapp` PR (#59211).
