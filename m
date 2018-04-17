From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jumanpp: init at 1.02
Date: Tue, 17 Apr 2018 21:05:32 +0000
Message-ID: <39056.c382145923@nixpkgs.nixlore.dev>
In-Reply-To: <39056@nixpkgs.nixlore.dev>
References: <39056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39056#issuecomment-382145923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39056&attempt_id=a6edd9ef-b3ec-41d4-b8aa-05b6eb604f89)

Attempted: jumanpp

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 jumanpp-resource/dic.base jumanpp-resource/dic.bin jumanpp-resource/dic.da jumanpp-resource/dic.form jumanpp-resource/dic.form_type jumanpp-resource/dic.imis jumanpp-resource/dic.pos jumanpp-resource/dic.read jumanpp-resource/dic.rep jumanpp-resource/dic.spos jumanpp-resource/feature.def jumanpp-resource/freq_words.list jumanpp-resource/lang.mdl jumanpp-resource/lang.mdl.nnet jumanpp-resource/version jumanpp-resource/weight.mdl '/nix/store/vz8kxf7rs8913d6yig9dz1gxcyfzbzxg-jumanpp/share/jumanpp'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p '/nix/store/vz8kxf7rs8913d6yig9dz1gxcyfzbzxg-jumanpp/share/jumanpp'
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 jumanpp-resource/lang.mdl.direct jumanpp-resource/lang.mdl.map jumanpp-resource/lang.mdl.nnet.map jumanpp-resource/weight.mdl.map jumanpp-resource/dic.base.map jumanpp-resource/dic.form.map jumanpp-resource/dic.form_type.map jumanpp-resource/dic.imis.map jumanpp-resource/dic.pos.map jumanpp-resource/dic.read.map jumanpp-resource/dic.rep.map jumanpp-resource/dic.spos.map '/nix/store/vz8kxf7rs8913d6yig9dz1gxcyfzbzxg-jumanpp/share/jumanpp'
make[2]: Leaving directory '/private/tmp/nix-build-jumanpp.drv-0/jumanpp-1.02'
make[1]: Leaving directory '/private/tmp/nix-build-jumanpp.drv-0/jumanpp-1.02'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vz8kxf7rs8913d6yig9dz1gxcyfzbzxg-jumanpp/bin
patching script interpreter paths in /nix/store/vz8kxf7rs8913d6yig9dz1gxcyfzbzxg-jumanpp
/nix/store/vz8kxf7rs8913d6yig9dz1gxcyfzbzxg-jumanpp
```
