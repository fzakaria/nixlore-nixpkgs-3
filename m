From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Some?) KDE apps not usable outside of full kde install
Date: Sun, 16 Oct 2016 14:00:02 +0000
Message-ID: <9680.c254048621@nixpkgs.nixlore.dev>
In-Reply-To: <9680@nixpkgs.nixlore.dev>
References: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680#issuecomment-254048621
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@solson: see https://github.com/NixOS/nixpkgs/issues/17448#issuecomment-246200371 for more recent discussion. Our KDE packaging still isn't designed to handle installation by `nix-env` (although it does work partially).
