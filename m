From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Mon, 09 Feb 2015 09:07:52 +0000
Message-ID: <6208.c73476831@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73476831
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@valeriangalliat yes that's a good idea. Also the default value of `networking.firewall.nat.ipv6` should take in account http://nixos.org/nixos/manual/ch-options.html#opt-networking.enableIPv6
