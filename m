From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Linux kernel: enable CONFIG_CHECKPOINT_RESTORE
Date: Tue, 12 Aug 2014 16:35:27 +0000
Message-ID: <3545.c51940248@nixpkgs.nixlore.dev>
In-Reply-To: <3545@nixpkgs.nixlore.dev>
References: <3545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3545#issuecomment-51940248
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding Debian, the following bugs:

682700: http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=682700
682734: http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=682734
730614: http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=730614

claim that the option is enabled.

According to http://fedoraproject.org/wiki/Features/Checkpoint_Restore Fedora 19 has it also.

I have no idea regarding security implications, though.
