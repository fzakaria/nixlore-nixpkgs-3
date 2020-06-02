From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables: iif/oif startup problems
Date: Tue, 02 Jun 2020 16:29:08 +0000
Message-ID: <71227.c637665794@nixpkgs.nixlore.dev>
In-Reply-To: <71227@nixpkgs.nixlore.dev>
References: <71227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71227#issuecomment-637665794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I migrated to oifname and iifname for now, which are a bit more expensive, but work reliably.

This is my takeaway. Just don't use `iif` and `oif`.
