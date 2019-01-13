From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.virtualboxGuestAdditions: fix build after xorg 1.20
Date: Sun, 13 Jan 2019 09:42:23 +0000
Message-ID: <53867.c453815445@nixpkgs.nixlore.dev>
In-Reply-To: <53867@nixpkgs.nixlore.dev>
References: <53867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53867#issuecomment-453815445
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  Except I'd prefer to keep the expression working with 119 as well, so I pushed 626233eee6e.

I suspect there's a better way for this thing via https://github.com/NixOS/nixpkgs/pull/50280 but I just don't have energy to solve everything...
