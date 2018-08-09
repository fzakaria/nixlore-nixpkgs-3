From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Authen-ModAuthPubTkt: init at 0.1.1
Date: Thu, 09 Aug 2018 06:54:32 +0000
Message-ID: <44785.c411656414@nixpkgs.nixlore.dev>
In-Reply-To: <44785@nixpkgs.nixlore.dev>
References: <44785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44785#issuecomment-411656414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44785&attempt_id=ad44f439-06dd-46d9-bf8e-4b7f108e8637)

Attempted: perlPackages.AuthenModAuthPubTkt

Partial log (click to expand)
```
Moving /nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1/share/man/man3 to /nix/store/43p51azm2i3x3vgfkwhzib18vsrwk2xz-perl-Authen-ModAuthPubTkt-0.1.1-devdoc/share/man/man3
Removing empty /nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1/share/man/ and (possibly) its parents
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1/lib  /nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1/bin
patching script interpreter paths in /nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1
/nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1/bin/mod_auth_pubtkt.pl: interpreter directive changed from "/usr/bin/env perl -I/nix/store/r6x03hk2mssx2jbi0zpaazbv02q3hprw-perl-5.24.4/lib/perl5/site_perl -I/nix/store/2i27vi3b082sra643qwc86cp5rik6amm-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/r6x03hk2mssx2jbi0zpaazbv02q3hprw-perl-5.24.4/lib/perl5/site_perl -I/nix/store/2i27vi3b082sra643qwc86cp5rik6amm-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/r6x03hk2mssx2jbi0zpaazbv02q3hprw-perl-5.24.4/lib/perl5/site_perl -I/nix/store/2i27vi3b082sra643qwc86cp5rik6amm-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1/lib/perl5/site_perl" to "/nix/store/r6x03hk2mssx2jbi0zpaazbv02q3hprw-perl-5.24.4/bin/perl -I/nix/store/r6x03hk2mssx2jbi0zpaazbv02q3hprw-perl-5.24.4/lib/perl5/site_perl -I/nix/store/2i27vi3b082sra643qwc86cp5rik6amm-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/r6x03hk2mssx2jbi0zpaazbv02q3hprw-perl-5.24.4/lib/perl5/site_perl -I/nix/store/2i27vi3b082sra643qwc86cp5rik6amm-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/r6x03hk2mssx2jbi0zpaazbv02q3hprw-perl-5.24.4/lib/perl5/site_perl -I/nix/store/2i27vi3b082sra643qwc86cp5rik6amm-perl-IPC-Run3-0.048/lib/perl5/site_perl -I/nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1/lib/perl5/site_perl"
gzipping man pages under /nix/store/43p51azm2i3x3vgfkwhzib18vsrwk2xz-perl-Authen-ModAuthPubTkt-0.1.1-devdoc/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/43p51azm2i3x3vgfkwhzib18vsrwk2xz-perl-Authen-ModAuthPubTkt-0.1.1-devdoc
/nix/store/hibbjrm51gh9ypwnn03sw6q9n7ky0hyv-perl-Authen-ModAuthPubTkt-0.1.1
```
