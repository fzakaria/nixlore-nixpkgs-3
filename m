From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi doesn't work on intel (nixos 19.09)
Date: Sun, 12 Jul 2020 11:59:35 +0000
Message-ID: <71109.c657212232@nixpkgs.nixlore.dev>
In-Reply-To: <71109@nixpkgs.nixlore.dev>
References: <71109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71109#issuecomment-657212232
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still an issue for anyone on `20.03` or `nixos-unstable`?
I once temporarily had the `no function __vaDriverInit_1_0` error on one Chromium release (pre M80, maybe M79?) but no issues since then (using Kaby Lake and tested with both Intel VA-API drivers).

I'll close this issue in the hopes that this fixed itself in the meantime. If this is still an issue just add a comment and I'll reopen it ;)
