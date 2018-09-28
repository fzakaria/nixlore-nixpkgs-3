From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Remove non-working socket activation
Date: Fri, 28 Sep 2018 13:00:09 +0000
Message-ID: <47449.c425427984@nixpkgs.nixlore.dev>
In-Reply-To: <47449@nixpkgs.nixlore.dev>
References: <47449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47449#issuecomment-425427984
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 it was bit late when I made this so I forgot the `mkRemovedOptionModule` until I woke this morning.

Should be fixed now.
