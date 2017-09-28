From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] routino: init at 3.2
Date: Thu, 28 Sep 2017 12:34:00 +0000
Message-ID: <29755.c332822119@nixpkgs.nixlore.dev>
In-Reply-To: <29755@nixpkgs.nixlore.dev>
References: <29755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29755#issuecomment-332822119
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install phase prints this, but exits with code 0. Is this OK?
```
create-icons.pl
Can't locate Graphics/Magick.pm in @INC (you may need to install the Graphics::Magick module) (@INC contains: /nix/store/yj4b630bm6yscdw8j2sa1sb61j3rdqsy-perl-5.24.2/lib/perl5/site_perl/5.24.2/x86_64-linux-thread-multi /nix/store/yj4b630bm6yscdw8j2sa1sb61j3rdqsy-perl-5.24.2/lib/perl5/site_perl/5.24.2 /nix/store/yj4b630bm6yscdw8j2sa1sb61j3rdqsy-perl-5.24.2/lib/perl5/site_perl /nix/store/yj4b630bm6yscdw8j2sa1sb61j3rdqsy-perl-5.24.2/lib/perl5/site_perl/5.24.2/x86_64-linux-thread-multi /nix/store/yj4b630bm6yscdw8j2sa1sb61j3rdqsy-perl-5.24.2/lib/perl5/site_perl/5.24.2 /nix/store/yj4b630bm6yscdw8j2sa1sb61j3rdqsy-perl-5.24.2/lib/perl5/5.24.2/x86_64-linux-thread-multi /nix/store/yj4b630bm6yscdw8j2sa1sb61j3rdqsy-perl-5.24.2/lib/perl5/5.24.2 .) at create-icons.pl line 23.
BEGIN failed--compilation aborted at create-icons.pl line 23.
make[1]: *** [Makefile:156: www/routino/icons/ball-0.png] Error 2
```
