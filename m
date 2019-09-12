From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman shows a cryptic warning on startup (xfce)
Date: Thu, 12 Sep 2019 15:41:30 +0000
Message-ID: <68591.c530884770@nixpkgs.nixlore.dev>
In-Reply-To: <68591@nixpkgs.nixlore.dev>
References: <68591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68591#issuecomment-530884770
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to:
https://github.com/rycee/home-manager/blob/master/modules/services/blueman-applet.nix
the blueman package must be installed system-wide. This does the trick!
I feel like this should be discoverable by some other way than cryptic failure.
