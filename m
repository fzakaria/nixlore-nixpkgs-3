From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-enable some SysRq-s disabled by pulling in systemd defaults
Date: Sun, 29 Mar 2020 16:45:45 +0000
Message-ID: <83694.c605665062@nixpkgs.nixlore.dev>
In-Reply-To: <83694@nixpkgs.nixlore.dev>
References: <83694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83694#issuecomment-605665062
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% sure about the "vulnerability" arguments, but I will not say they have no credence, and per jwz, looks like the OOM screensaver killing isn't just about broken screensavers (i.e. it's not unwarranted) https://www.jwz.org/xscreensaver/faq.html 

Edit: some other interesting links
- https://en.wikipedia.org/wiki/Magic_SysRq_key
- https://bugs.launchpad.net/ubuntu/+source/linux/+bug/194676
- https://unix.stackexchange.com/questions/308906/why-is-magic-sysrq-not-enabled-by-default-on-some-systems-is-there-a-risk/308951#308951
