From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Sat, 23 Jun 2018 16:41:24 +0000
Message-ID: <42060.c399691863@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-399691863
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there are definitely use cases for `pkgsCross`. For instance `odroid-xu3-bootloader` (which packages a install script) could already benefit. Ditto for `tegra-uboot-flasher-scripts` if I ever manage to package that monster.
