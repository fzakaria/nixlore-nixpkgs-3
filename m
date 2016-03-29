From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] gnome3.20: init at 3.20.0
Date: Tue, 29 Mar 2016 09:24:24 +0000
Message-ID: <14290.c202797963@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290#issuecomment-202797963
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou it's probable that aisleriot is pulling gtk 3.18 instead of gtk 3.20 due to some dependency relying on gtk 3.18 (aisleriot -> libfoo -> gtk 3.18). You can find that with `nix-store -qR` of the aisleriot .drv.
