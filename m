From: "rachyandco" <rachyandco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nym-vpnd, nym-vpnc, nym-vpn-app: init at 2026.18.1; nixos/nym-vpn: init module
Date: Wed, 30 Dec 2026 23:51:38 +0000
Message-ID: <520938.c8238519937@nixpkgs.nixlore.dev>
In-Reply-To: <520938@nixpkgs.nixlore.dev>
References: <520938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520938#issuecomment-8238519937
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rachyandco there is no nym-vpnd in nixpkgs (nym package doesn't provide it, it's blockchain-related package, not vpn-related), so this app alone is kinda useless unless nym-vpnd installed manually

@iavael this PR now also adds nym-vpnd, nym-vpnc and a services.nym-vpn module, so hopefully the app works out of the box.
