From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: keep routes and routing policy rules under systemd-networkd
Date: Tue, 29 Dec 2026 16:05:08 +0000
Message-ID: <605664.c8191565991@nixpkgs.nixlore.dev>
In-Reply-To: <605664@nixpkgs.nixlore.dev>
References: <605664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605664#issuecomment-8191565991
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firewall zone is fine because it will simply do nothing when the interface names don't exist.
