From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: resync with upstream unit file
Date: Thu, 23 Jan 2020 13:00:41 +0000
Message-ID: <78360.c577671607@nixpkgs.nixlore.dev>
In-Reply-To: <78360@nixpkgs.nixlore.dev>
References: <78360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78360#issuecomment-577671607
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah. This. The reason I never upstreamed this is that the unit restart timer isn't at fault. Caddy itself retries without restarting.
