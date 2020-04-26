From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rock64: kernel for Rock64 and RockPro64 systems
Date: Sun, 26 Apr 2020 18:02:43 +0000
Message-ID: <86007.c619596360@nixpkgs.nixlore.dev>
In-Reply-To: <86007@nixpkgs.nixlore.dev>
References: <86007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86007#issuecomment-619596360
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak Yes I've been running root from a pcie nvme drive for months ( kernel/initrd on SD card ).

Using Panfrost on mesa-git, I'm running pantheon DE with no problems as well.

There may be a minor version patch in my nixpkgs that isn't applied to my kernel fork, but I've been running 5.5.7 specifically for some time now. Major version patches don't apply cleanly and need a bit of manual intervention.

The nixos-hardware repo does seems like it might be a fitting place for it.
