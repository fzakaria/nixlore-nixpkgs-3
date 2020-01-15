From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deluge: 1.1.11 -> 2.0.3
Date: Wed, 15 Jan 2020 04:05:30 +0000
Message-ID: <64542.c574486239@nixpkgs.nixlore.dev>
In-Reply-To: <64542@nixpkgs.nixlore.dev>
References: <64542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64542#issuecomment-574486239
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icons seems to appear fine outside of a `nix-shell`, presumably because `hicolor-icons-theme` is in my `systemPackages`, but within a `nix-shell`, many of the icons are indeed missing.  I am not seeing any warning messages, though.

Additionally, this behavior does not seem to be uncommon among GTK apps, so I wonder if somebody with more experience in this realm has some thoughts on the matter.
