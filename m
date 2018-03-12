From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos ddclient: support multiple domains and run via systemd timer
Date: Mon, 12 Mar 2018 15:49:15 +0000
Message-ID: <36864.c372358263@nixpkgs.nixlore.dev>
In-Reply-To: <36864@nixpkgs.nixlore.dev>
References: <36864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36864#issuecomment-372358263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36864&attempt_id=2d11f795-70b6-484c-80c6-0460aab32bd4)

Attempted: ddclient

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ql4mgjirzgj48ni303xgcqkshd7gclcs-perl-ddclient-3.8.3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ql4mgjirzgj48ni303xgcqkshd7gclcs-perl-ddclient-3.8.3/bin
patching script interpreter paths in /nix/store/ql4mgjirzgj48ni303xgcqkshd7gclcs-perl-ddclient-3.8.3
/nix/store/ql4mgjirzgj48ni303xgcqkshd7gclcs-perl-ddclient-3.8.3/bin/ddclient: interpreter directive changed from "/usr/bin/perl -w -I/nix/store/b2wwx668bc8a7bk9gq5jbqjk59xr9417-perl-IO-Socket-SSL-2.050/lib/perl5/site_perl -I/nix/store/qfrbfri1rn8nnnljfqxshzglmcmrng9f-perl-Net-SSLeay-1.77/lib/perl5/site_perl -I/nix/store/fjshgnp4vngscn8i3sv5jvgrd9lr7yz2-perl-URI-1.73/lib/perl5/site_perl -I/nix/store/v0qg83spj5kjxqjpmnhnlbvifrzci7rc-perl-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/lib/perl5/site_perl -I/nix/store/b2wwx668bc8a7bk9gq5jbqjk59xr9417-perl-IO-Socket-SSL-2.050/lib/perl5/site_perl -I/nix/store/qfrbfri1rn8nnnljfqxshzglmcmrng9f-perl-Net-SSLeay-1.77/lib/perl5/site_perl -I/nix/store/fjshgnp4vngscn8i3sv5jvgrd9lr7yz2-perl-URI-1.73/lib/perl5/site_perl -I/nix/store/v0qg83spj5kjxqjpmnhnlbvifrzci7rc-perl-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/lib/perl5/site_perl -I/nix/store/ql4mgjirzgj48ni303xgcqkshd7gclcs-perl-ddclient-3.8.3/lib/perl5/site_perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl -w -I/nix/store/b2wwx668bc8a7bk9gq5jbqjk59xr9417-perl-IO-Socket-SSL-2.050/lib/perl5/site_perl -I/nix/store/qfrbfri1rn8nnnljfqxshzglmcmrng9f-perl-Net-SSLeay-1.77/lib/perl5/site_perl -I/nix/store/fjshgnp4vngscn8i3sv5jvgrd9lr7yz2-perl-URI-1.73/lib/perl5/site_perl -I/nix/store/v0qg83spj5kjxqjpmnhnlbvifrzci7rc-perl-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/lib/perl5/site_perl -I/nix/store/b2wwx668bc8a7bk9gq5jbqjk59xr9417-perl-IO-Socket-SSL-2.050/lib/perl5/site_perl -I/nix/store/qfrbfri1rn8nnnljfqxshzglmcmrng9f-perl-Net-SSLeay-1.77/lib/perl5/site_perl -I/nix/store/fjshgnp4vngscn8i3sv5jvgrd9lr7yz2-perl-URI-1.73/lib/perl5/site_perl -I/nix/store/v0qg83spj5kjxqjpmnhnlbvifrzci7rc-perl-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/lib/perl5/site_perl -I/nix/store/ql4mgjirzgj48ni303xgcqkshd7gclcs-perl-ddclient-3.8.3/lib/perl5/site_perl"
checking for references to /build in /nix/store/ql4mgjirzgj48ni303xgcqkshd7gclcs-perl-ddclient-3.8.3...
/nix/store/ql4mgjirzgj48ni303xgcqkshd7gclcs-perl-ddclient-3.8.3
```
