From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Tue, 25 Jun 2019 04:33:15 +0000
Message-ID: <63754.c505278325@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-505278325
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several explanations:
- a recent bug made nixos-rebuild empty resolv.conf in absence of configured nameservers.
- edns (extended dns) can be blocked on certain networks, but it's a default on nixos.
- even though I know about the previous points I still have resolution problems like you do, which is really irritating, haven't looked into it yet though.
