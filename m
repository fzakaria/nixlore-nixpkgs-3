From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iwd: 0.22 -> 1.0
Date: Wed, 30 Oct 2019 20:17:58 +0000
Message-ID: <72321.c548093986@nixpkgs.nixlore.dev>
In-Reply-To: <72321@nixpkgs.nixlore.dev>
References: <72321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72321#issuecomment-548093986
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge quite yet-- they changed details in the dbus interface, so this update breaks iwd usage with NetworkManager.

I put together this fix which does the job for me, but would ideally have something more official and perhaps more complete ;).
https://github.com/dtzWill/nixpkgs/blob/96213b0560d8d8b8284ec2500c1b48af9aa51cf1/pkgs/tools/networking/network-manager/iwd-new-root-path.patch

The #iwd channel on freenode has some chat about this today, but haven't been following too closely (yet).
