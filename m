From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] IPv6 containers and NAT
Date: Mon, 09 Feb 2015 14:37:35 +0000
Message-ID: <6208.c73518275@nixpkgs.nixlore.dev>
In-Reply-To: <6208@nixpkgs.nixlore.dev>
References: <6208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6208#issuecomment-73518275
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `forwardIPv6Ports` allow forwarding local IPv4 ports to an IPv6 address?

Maybe `forwardIPv6Ports` and `forwardPorts` can be unified. The only way they differ is in the destination...
