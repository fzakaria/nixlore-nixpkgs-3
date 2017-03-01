From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.23 -> 21.38
Date: Wed, 01 Mar 2017 16:43:42 +0000
Message-ID: <23319.c283395902@nixpkgs.nixlore.dev>
In-Reply-To: <23319@nixpkgs.nixlore.dev>
References: <23319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23319#issuecomment-283395902
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those two commands never worked indeed. I did not mean to imply it was a regression of this PR. :)
Just wanted to point that out so we know there is room for improvement in a future PR on this package.

> ]$ nix-env -iA nixos.hwinfo
> [demo@nixos:~/testbuilds]$ hwinfo --version
> 21.23
> ]$ mk_isdnhwdb
> Cannot open /usr/share/hwinfo/ISDN.CDB.txt as stdin
> ]$ convert_hd
> Can't locate XML/Writer.pm in @INC (you may need to install the XML::Writer module) (@INC contains: /home/demo/.nix-profile/lib/perl5/site_perl /nix/var/nix/profiles/default/lib/perl5/site_perl /run/current-system/sw/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi /run/current-system/sw/lib/perl5/site_perl/5.22.2 /run/current-system/sw/lib/perl5/site_perl /nix/store/p7k810475bbk0v9wi418sz8jh3dzlpiz-perl-5.22.2/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi /nix/store/p7k810475bbk0v9wi418sz8jh3dzlpiz-perl-5.22.2/lib/perl5/site_perl/5.22.2 /nix/store/p7k810475bbk0v9wi418sz8jh3dzlpiz-perl-5.22.2/lib/perl5/5.22.2/x86_64-linux-thread-multi /nix/store/p7k810475bbk0v9wi418sz8jh3dzlpiz-perl-5.22.2/lib/perl5/5.22.2 .) at /home/demo/.nix-profile/bin/convert_hd line 4.
> BEGIN failed--compilation aborted at /home/demo/.nix-profile/bin/convert_hd line 4.
