From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Kernel_warning_about_zswap_during_boot_after_16.03_?= =?utf-8?q?=E2=86=92_16.09?=
Date: Thu, 15 Sep 2016 01:57:34 +0000
Message-ID: <18533.c247211694@nixpkgs.nixlore.dev>
In-Reply-To: <18533@nixpkgs.nixlore.dev>
References: <18533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18533#issuecomment-247211694
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same thing at work, I have not yet dug into this.

When I have a few minutes, I am going to try adding the modules mentioned here:
http://techpatterns.com/forums/about2444.html

Not quite sure where to put them yet, but I suspect `boot.initrd.kernelModules`
