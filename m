From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Sun, 09 Jul 2017 14:06:43 +0000
Message-ID: <11864.c313921946@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-313921946
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i have started to play with apparmor. For generating new profiles with aa-genprof, as i understand from reading https://wiki.archlinux.org/index.php/AppArmor#Auditing_and_generating_profiles, i will have to have a running auditd.
Now i am up to build an auditd NixOS module.
