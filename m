From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Sat, 16 Nov 2013 16:53:46 +0000
Message-ID: <1224.c28630569@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-28630569
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try using a different graphic card if you have one. You could try disconnecting all hardware which you don't need. You could also try installing nixos to disk on a different machine, then put the installed nixos into that machine. Unfortunately the feature providing multiple "children" of one config in the boot menu is gone and has not yet been resurrected.. You can still try installing different kernel versions easily then pick older configurations in the boot menu. http://nixos.org/releases/nixos/unstable/ here you can get older isos (2011, 2012) and see whether they suceed. Maybe this helps finding out what could be causing the problem, too.
