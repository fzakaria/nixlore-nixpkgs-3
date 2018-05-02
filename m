From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.2 -> 0.11.3
Date: Wed, 02 May 2018 16:26:39 +0000
Message-ID: <39864.c386037937@nixpkgs.nixlore.dev>
In-Reply-To: <39864@nixpkgs.nixlore.dev>
References: <39864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39864#issuecomment-386037937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39864&attempt_id=2ea9f362-be3c-4a7d-9a36-1d0c6f5f29bd)

Attempted: umockdev

Partial log (click to expand)
```
shrinking /nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3/bin/umockdev-record
shrinking /nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3/bin/umockdev-run
shrinking /nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3/lib/libumockdev.so.0.3.0
shrinking /nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3/lib/libumockdev-preload.so.0.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3/lib  /nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3/bin
patching script interpreter paths in /nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3
/nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3/bin/umockdev-wrapper: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3...
/nix/store/9pawdmm90iqiajmzgpn3wwibhsfgib5g-umockdev-0.11.3
```
