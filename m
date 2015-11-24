From: "afranchuk" <afranchuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox VMs cause hard lockups with linux 3.18(?)
Date: Tue, 24 Nov 2015 22:31:46 +0000
Message-ID: <9912.c159427233@nixpkgs.nixlore.dev>
In-Reply-To: <9912@nixpkgs.nixlore.dev>
References: <9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9912#issuecomment-159427233
X-GitHub-Login: afranchuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue. I'm on NixOS 15.09 with linux 3.18.24 and nvidia 352.55 drivers, and I can reliably make the kernel panic by starting up a VirtualBox VM (running Windows 7) and then opening Firefox.

However, if I have Firefox open first, and then start up the VM, everything works fine.

EDIT: The "fix" of updating to Linux 4.2 does solve the problem, albeit if someone did want to use linux 3.18 they'd be out of luck.
