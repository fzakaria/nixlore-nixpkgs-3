From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 20:35:16 +0000
Message-ID: <9948.c141831922@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141831922
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that config option is supposed to default to "Y", I wonder if it's been enabled all this time. I mean, the only reason I can think of that wifi isn't working for @aaronlevin is because it's _not_ enabled... It would be nice to have a way to know at a glance what configuration options were enabled for a given kernel.

If it's not being enabled by default, then yes, I think we ought to enable it for all supporting kernels.
