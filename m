From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard Interface Setup should be more resilient & user friendly
Date: Wed, 15 Aug 2018 21:08:26 +0000
Message-ID: <41874.c413337559@nixpkgs.nixlore.dev>
In-Reply-To: <41874@nixpkgs.nixlore.dev>
References: <41874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41874#issuecomment-413337559
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to go one step further than deleting the interface. I needed to stop the `wireguard-wg0.service` via `systemctl stop wireguard-wg0.service` then redeploy configuration. But this solved it for me. Nixos should handle this much more gracefully.
