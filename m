From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NAT module: allow hot rules replace after `nixos-rebuild switch`
Date: Mon, 30 May 2016 08:33:42 +0000
Message-ID: <15815.c222441564@nixpkgs.nixlore.dev>
In-Reply-To: <15815@nixpkgs.nixlore.dev>
References: <15815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15815#issuecomment-222441564
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real question is why do we have a `nat.service` to begin with, rather than a generic `iptables.service`. (The NAT rules do get reloaded properly when the firewall is enabled.)
