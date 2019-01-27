From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchbay, patchwork: init with appimage-run
Date: Sun, 27 Jan 2019 11:12:10 +0000
Message-ID: <53156.r196822572@nixpkgs.nixlore.dev>
In-Reply-To: <53156@nixpkgs.nixlore.dev>
References: <53156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53156#pullrequestreview-196822572
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not how appimage-run is meant to be used, it's meant to be a quick escape hatch, like steam-run. appimage-run unnecessarily extracts into the users home directory.

I built an alternative at some point, ~~I'll see if I can find and fix it~~ pr'd as #54693. For the moment, I'd like to find a better option instead of merging this
