From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sat, 29 Apr 2017 13:18:08 +0000
Message-ID: <25311.c298168543@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-298168543
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few months ago after playing with systemd-analyze I noticed it was slowing down the boot considerably. Since I don't use LVM or ZFS and I masked it out and had no problems so far.
