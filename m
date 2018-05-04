From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: wrap `XDG_DATA_DIRS` with `hicolor-icon-theme`
Date: Fri, 04 May 2018 20:45:47 +0000
Message-ID: <39913.c386729861@nixpkgs.nixlore.dev>
In-Reply-To: <39913@nixpkgs.nixlore.dev>
References: <39913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39913#issuecomment-386729861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39913&attempt_id=6d96c477-8440-4f8f-8edc-5a9e7a468cbe)

Attempted: shutter

Partial log (click to expand)
```
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94/share/shutter/resources/system/plugins/shell/spgrayscale/spgrayscale: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94/share/shutter/resources/system/plugins/perl/spwatermark/spwatermark: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94/share/shutter/resources/system/plugins/perl/spshadow/spshadow: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94/share/shutter/resources/system/plugins/perl/spsepia/spsepia: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94/share/shutter/resources/system/plugins/perl/spresize/spresize: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94/share/shutter/resources/system/plugins/perl/sppolaroid/sppolaroid: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94/share/shutter/resources/system/plugins/perl/spnegate/spnegate: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94/share/shutter/resources/system/plugins/perl/spbardistortion/spbardistortion: interpreter directive changed from " /usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94...
/nix/store/gff6h3l26y8d51hxk9g3m0prvk9vkrxg-shutter-0.94
```
