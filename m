From: "knuton" <knuton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wi-Fi fails to work when connman is enabled with networking.connman.enable = true.
Date: Sat, 19 Jun 2021 21:02:13 +0000
Message-ID: <23196.c864463246@nixpkgs.nixlore.dev>
In-Reply-To: <23196@nixpkgs.nixlore.dev>
References: <23196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23196#issuecomment-864463246
X-GitHub-Login: knuton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I close this considering @knuton's report that this is not an issue on stable and unstable anymore.

My report above was about a version of nixpkgs with https://github.com/NixOS/nixpkgs/pull/104722 applied, however this patch has been reverted in upstream nixpkgs and no longer is present in 21.05 (see also https://github.com/NixOS/nixpkgs/issues/107341#issuecomment-862155447).

So I can't say how this behaves in current NixOS, sorry. :-)
