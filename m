From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 20:05:42 +0000
Message-ID: <9948.c141828757@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141828757
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any interesting message in `dmesg`? Want to make sure `brcmfmac` found the firmware. At least the kernel module is loaded, which is a good sign.
