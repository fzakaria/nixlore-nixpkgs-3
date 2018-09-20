From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: 0.94 -> 0.94.2
Date: Thu, 20 Sep 2018 11:09:55 +0000
Message-ID: <46958.c423143880@nixpkgs.nixlore.dev>
In-Reply-To: <46958@nixpkgs.nixlore.dev>
References: <46958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46958#issuecomment-423143880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46958&attempt_id=b175cc02-6be9-4939-84a5-f86cc0e4a16b)

Attempted: shutter

Partial log (click to expand)
```
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2/share/shutter/resources/system/plugins/perl/spresize/spresize: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2/share/shutter/resources/system/plugins/perl/spwatermark/spwatermark: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2/share/shutter/resources/system/upload_plugins/upload/Dropbox.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2/share/shutter/resources/system/upload_plugins/upload/vgyme.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2/share/shutter/resources/system/upload_plugins/upload/Imgur.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2/share/shutter/resources/system/upload_plugins/upload/ToileLibre.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2/share/shutter/resources/system/upload_plugins/upload/Gyazo.pm: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2/bin/.shutter-wrapped: interpreter directive changed from " /usr/bin/perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2...
/nix/store/0jyfmczl24fqxj48s33ldxpsf9171yy1-shutter-0.94.2
```
