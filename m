From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks-libev: enable firewall ports
Date: Thu, 27 Jun 2019 04:15:52 +0000
Message-ID: <58649.r254998236@nixpkgs.nixlore.dev>
In-Reply-To: <58649@nixpkgs.nixlore.dev>
References: <58649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58649#pullrequestreview-254998236
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I do not use `shadowsocks`, but I tried out this PR on my system and used `iptables -S` to verify that it opens the desired firewall ports.  I also read the checklist in the "Updating Modules" section of the Nixpkgs manual and did not see anything there that needs to be done for this PR, so I think it should be merged.

Reviewed-by: gazally <gazally@users.noreply.github.com>
