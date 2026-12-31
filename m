From: "perojas3" <perojas3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] linuxPackages.xone: 0.5.8 -> 0.6.0
Date: Thu, 31 Dec 2026 02:46:59 +0000
Message-ID: <609642.c8242198059@nixpkgs.nixlore.dev>
In-Reply-To: <609642@nixpkgs.nixlore.dev>
References: <609642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609642#issuecomment-8242198059
X-GitHub-Login: perojas3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231024659.U4NjxEioGOu4KFG8HSAHln0tEyt0DOrFno1MKB1C870@z>

I tested this branch on NixOS 26.11:
- The Kernel 7.4 builds: check the version running with `uname -r`.
- xone builds.
- The dongle pairs.
- The controller reconnects after reboot.
