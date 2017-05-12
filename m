From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing "display-manager" job when enabling sddm
Date: Fri, 12 May 2017 13:29:51 +0000
Message-ID: <25735.c301076516@nixpkgs.nixlore.dev>
In-Reply-To: <25735@nixpkgs.nixlore.dev>
References: <25735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25735#issuecomment-301076516
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1, setting `services.xserver.enable = mkDefault true` in case any display/desktop manager is enabled might be even more user friendly.

This should be easier to do if we group the display managers in a single enum option (still hoping to see #20271 getting merged some day :) )
