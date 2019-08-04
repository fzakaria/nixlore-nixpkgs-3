From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: add wrapQtAppsHook
Date: Sun, 04 Aug 2019 06:36:07 +0000
Message-ID: <65895.r270482853@nixpkgs.nixlore.dev>
In-Reply-To: <65895@nixpkgs.nixlore.dev>
References: <65895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65895#pullrequestreview-270482853
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Are we sure `wrapGAppsHook` is needed here?

I'm assuming it was there before because it wraps `XDG_DATA_DIRS`, and `wrapQtAppsHook` does that so it should be unneeded.
