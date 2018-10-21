From: "xel" <xel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GC Warning: Bad initial heap size 100000 - ignoring it.
Date: Sun, 21 Oct 2018 09:57:38 +0000
Message-ID: <43339.c431654895@nixpkgs.nixlore.dev>
In-Reply-To: <43339@nixpkgs.nixlore.dev>
References: <43339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43339#issuecomment-431654895
X-GitHub-Login: xel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same warning when installing 18.09 on a Thinkpad T570 with 16GB ram. and as @pukkamustard correctly stated seems to be caused by https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/installation-device.nix#L66
