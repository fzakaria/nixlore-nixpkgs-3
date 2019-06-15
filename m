From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable kernel config option for raw HID devices
Date: Sat, 15 Jun 2019 14:21:13 +0000
Message-ID: <63142.c502370886@nixpkgs.nixlore.dev>
In-Reply-To: <63142@nixpkgs.nixlore.dev>
References: <63142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63142#issuecomment-502370886
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's good practice to compare against other distributions. Is it enabled on debian/ubuntu for instance ?

Here it is in Debian: https://salsa.debian.org/kernel-team/linux/blob/master/debian/config/config#L940

And in Ubuntu: https://kernel.ubuntu.com/git/ubuntu/ubuntu-cosmic.git/tree/arch/x86/configs/x86_64_defconfig#n242

And in CentOS: https://git.centos.org/rpms/kernel/blob/c7/f/SOURCES/kernel-3.10.0-x86_64.config#_4672

(It may be worth trawling some of these default configs at some point in the future to see if it would be beneficial enabling / allowing easy enablement of other flags)
