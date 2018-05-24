From: "mcs0042" <mcs0042@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Thu, 24 May 2018 01:44:51 +0000
Message-ID: <40388.c391560750@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-391560750
X-GitHub-Login: mcs0042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried installing NixOS yesterday (using 18.03, the version from [nixos.org](https://nixos.org/nixos/download.html)) and I'm running into a similar issue, even when using the default configuration.nix with a few lines uncommented. As above, when I try to shutdown, log out, or reboot, everything freezes and I'm forced to do a hard shutdown. When I start back up, my fan often (but not always) goes into super-high-speed mode. Furthermore, when starting back up, I usually end up in a tty rather than on the login screen, even though I have KDE enabled, but I think this might be a consequence of the hard shutdown.

More specifically,
- I'm using NixOS version 18.03.132405.ee80654b526-x86_64
- I'm using an Intel i7-7700HQ and NVIDIA GTX 1060
- I'm dual-booting with Windows 10
- Previously, I ran Manjaro. I don't think I ever had a problem with freezing during shutdown or the fan problem on boot, but I do remember that my fan went into super-high-mode a couple of times after suspending. Unfortunately, I'm not certain what version of Linux I was using (beyond the fact that it was version 4.x, but I'm not sure how much that helps)
- After the fan problem showed up on Nix, there were a couple of times where I boot to Windows or installation media and the fan problem showed up there (to be clear, I've never had the fan problem on Windows; the installation media was made less than a day ago, so I can't really draw any conclusions about that case)

Please let me know if there's any other information I can provide!
