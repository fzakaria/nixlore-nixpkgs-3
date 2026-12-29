From: "KakatkarAkshay" <KakatkarAkshay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: keep routes and routing policy rules under systemd-networkd
Date: Tue, 29 Dec 2026 15:56:29 +0000
Message-ID: <605664.c8191315093@nixpkgs.nixlore.dev>
In-Reply-To: <605664@nixpkgs.nixlore.dev>
References: <605664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605664#issuecomment-8191315093
X-GitHub-Login: KakatkarAkshay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for missing this. The firewall zone also has an issue where it's defined even with no clients configured. Should we guard the whole block the way wg-quick does?
