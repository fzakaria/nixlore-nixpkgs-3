From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.0-rc5 -> 0.8.0
Date: Thu, 23 May 2019 19:56:44 +0000
Message-ID: <61969.c495362618@nixpkgs.nixlore.dev>
In-Reply-To: <61969@nixpkgs.nixlore.dev>
References: <61969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61969#issuecomment-495362618
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build linuxPackages_latest_hardened.zfsUnstable linuxPackages_hardened.zfsUnstable linuxPackages.zfsUnstable linuxPackages_latest.zfsUnstable
@GrahamcOfBorg test zfs

Test with `nix-build nixos/tests/zfs.nix` - working.
