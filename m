From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Mon, 09 Feb 2015 09:02:15 +0000
Message-ID: <6208.c73476156@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73476156
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW this IPv6 NAT is maybe an edge case, do you think it should be disabled by default? A configuration option like `networking.firewall.nat.ipv6 = true;` to enable it explicitely (and maybe enable it automatically if `forwardIPv6Ports` is set)? I don't want to bloat everyone's NAT with this IPv6 feature if they don't need it.
