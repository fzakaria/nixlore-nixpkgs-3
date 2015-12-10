From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: add service
Date: Thu, 10 Dec 2015 15:33:17 +0000
Message-ID: <11548.c163660223@nixpkgs.nixlore.dev>
In-Reply-To: <11548@nixpkgs.nixlore.dev>
References: <11548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11548#issuecomment-163660223
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "they" I meant Arch and Gentoo. :) miniupnpd only uses the chains set via `upnp_forward_chain` and `upnp_nat_chain` in the config and doesn't touch the firewall.
