From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Tue, 04 Aug 2026 12:28:09 +0000
Message-ID: <72580.c5179024149@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-5179024149
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NAT with nftables and `ve-*` in `internalInterfaces` was actually working for me without any further modifications up until maybe a few weeks/months (I don't remember exactly) ago, when it failed again like described in this issue. Any idea why that could be, were there any relevant commits recently?
