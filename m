From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.pcmanfm-qt: fix default wallpaper
Date: Fri, 19 Jun 2020 10:11:28 +0000
Message-ID: <87623.c646554754@nixpkgs.nixlore.dev>
In-Reply-To: <87623@nixpkgs.nixlore.dev>
References: <87623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87623#issuecomment-646554754
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently imho the best (and only without further indirection and hackery) way to have a stable path that always points to the currently active lxqt-themes package.

Also fixed a missing slash in this path.
