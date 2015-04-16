From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Thu, 16 Apr 2015 14:35:00 +0000
Message-ID: <7406.c93749877@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-93749877
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The problem is that our grub config is (and should be) generated just from the expressions, i.e.~~ The grub items are generated independently of the machine it will be run on. We still might integrate such behavior e.g. into `nixos-rebuild switch`; or if something like the above script can work generically, detecting _during boot-time_...
