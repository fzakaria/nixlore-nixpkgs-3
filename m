From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfpc, libgee_0_8: Add darwin support
Date: Thu, 16 Mar 2017 21:31:09 +0000
Message-ID: <23954.c287197284@nixpkgs.nixlore.dev>
In-Reply-To: <23954@nixpkgs.nixlore.dev>
References: <23954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23954#issuecomment-287197284
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's actually using [`gnome3.libgee-0.18.0`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/3.22/core/libgee/default.nix), not sure why that isn't defined top-level.
