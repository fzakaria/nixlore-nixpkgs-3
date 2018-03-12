From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos ddclient: support multiple domains and run via systemd timer
Date: Mon, 12 Mar 2018 15:49:11 +0000
Message-ID: <36864.c372358235@nixpkgs.nixlore.dev>
In-Reply-To: <36864@nixpkgs.nixlore.dev>
References: <36864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36864#issuecomment-372358235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36864&attempt_id=16641278-4e29-410d-80bf-bc5159b499c1)

Attempted: ddclient

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3gwki8430q4shzkqqy5zqmfl19c9sim0-perl-ddclient-3.8.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3gwki8430q4shzkqqy5zqmfl19c9sim0-perl-ddclient-3.8.3/bin 
patching script interpreter paths in /nix/store/3gwki8430q4shzkqqy5zqmfl19c9sim0-perl-ddclient-3.8.3
/nix/store/3gwki8430q4shzkqqy5zqmfl19c9sim0-perl-ddclient-3.8.3/bin/ddclient: interpreter directive changed from "/usr/bin/perl -w -I/nix/store/k4pbpl837wbsdzhvqj5a2khz9idmqwzi-perl-IO-Socket-SSL-2.050/lib/perl5/site_perl -I/nix/store/iahqmdckx09v1ipqry1lrq0ki8d1qsxf-perl-Net-SSLeay-1.77/lib/perl5/site_perl -I/nix/store/qc04jc17k17h2xfl4v7iq865qidgcq8q-perl-URI-1.73/lib/perl5/site_perl -I/nix/store/m8xsir8lnx6jz9h7n5lrnk26vf3g3hdd-perl-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/lib/perl5/site_perl -I/nix/store/k4pbpl837wbsdzhvqj5a2khz9idmqwzi-perl-IO-Socket-SSL-2.050/lib/perl5/site_perl -I/nix/store/iahqmdckx09v1ipqry1lrq0ki8d1qsxf-perl-Net-SSLeay-1.77/lib/perl5/site_perl -I/nix/store/qc04jc17k17h2xfl4v7iq865qidgcq8q-perl-URI-1.73/lib/perl5/site_perl -I/nix/store/m8xsir8lnx6jz9h7n5lrnk26vf3g3hdd-perl-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/lib/perl5/site_perl -I/nix/store/3gwki8430q4shzkqqy5zqmfl19c9sim0-perl-ddclient-3.8.3/lib/perl5/site_perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -w -I/nix/store/k4pbpl837wbsdzhvqj5a2khz9idmqwzi-perl-IO-Socket-SSL-2.050/lib/perl5/site_perl -I/nix/store/iahqmdckx09v1ipqry1lrq0ki8d1qsxf-perl-Net-SSLeay-1.77/lib/perl5/site_perl -I/nix/store/qc04jc17k17h2xfl4v7iq865qidgcq8q-perl-URI-1.73/lib/perl5/site_perl -I/nix/store/m8xsir8lnx6jz9h7n5lrnk26vf3g3hdd-perl-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/lib/perl5/site_perl -I/nix/store/k4pbpl837wbsdzhvqj5a2khz9idmqwzi-perl-IO-Socket-SSL-2.050/lib/perl5/site_perl -I/nix/store/iahqmdckx09v1ipqry1lrq0ki8d1qsxf-perl-Net-SSLeay-1.77/lib/perl5/site_perl -I/nix/store/qc04jc17k17h2xfl4v7iq865qidgcq8q-perl-URI-1.73/lib/perl5/site_perl -I/nix/store/m8xsir8lnx6jz9h7n5lrnk26vf3g3hdd-perl-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/lib/perl5/site_perl -I/nix/store/3gwki8430q4shzkqqy5zqmfl19c9sim0-perl-ddclient-3.8.3/lib/perl5/site_perl"
checking for references to /tmp/nix-build-perl-ddclient-3.8.3.drv-0 in /nix/store/3gwki8430q4shzkqqy5zqmfl19c9sim0-perl-ddclient-3.8.3...
/nix/store/3gwki8430q4shzkqqy5zqmfl19c9sim0-perl-ddclient-3.8.3
```
