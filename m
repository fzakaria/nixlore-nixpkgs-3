From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mozo (menu editor) does not work in MATE
Date: Thu, 10 Jan 2019 17:01:40 +0000
Message-ID: <53758.c453172238@nixpkgs.nixlore.dev>
In-Reply-To: <53758@nixpkgs.nixlore.dev>
References: <53758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53758#issuecomment-453172238
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed this on my system with an overlay for mozo-1.21.0. I'm not sure how to make a pull request for something this, I'm also confused if I need both `wrapGAppsHook` (because it uses `gobject-introspection` now instead of a direct binding) and `wrapPython`. If someone wants to give me some guidance, I can make the pull request myself, but for the record, upgrading to mozo-1.21.0 (and switching from Python2 to Python3) would fix this.
