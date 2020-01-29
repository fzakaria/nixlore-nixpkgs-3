From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20200121 -> 0.0.20200128
Date: Wed, 29 Jan 2020 08:27:59 +0000
Message-ID: <78726.c579647757@nixpkgs.nixlore.dev>
In-Reply-To: <78726@nixpkgs.nixlore.dev>
References: <78726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78726#issuecomment-579647757
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, it's actually a compat-update for the kernels `3.10 <= Linux <= 5.5.y`, as WireGuard has been merged into the kernel and will be released in 5.6.
