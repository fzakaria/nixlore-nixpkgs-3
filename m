From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs-tools fails to build
Date: Mon, 26 Oct 2020 17:44:21 +0000
Message-ID: <86252.c716715312@nixpkgs.nixlore.dev>
In-Reply-To: <86252@nixpkgs.nixlore.dev>
References: <86252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86252#issuecomment-716715312
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the issue anymore.
```
[davidak@gaming:~]$ nix-build "<nixpkgs>" -A bcachefs-tools -I nixpkgs=channel:nixpkgs-unstable
unpacking 'https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz'...
these paths will be fetched (11.06 MiB download, 56.36 MiB unpacked):
  /nix/store/3ik0icsycx1ppawiji899iq8f1a7qmc8-lvm2-2.03.10-lib
  /nix/store/415z4csskvxvi80lvi16v23rnp5086sx-systemd-246
  /nix/store/7wrjzpn5vva1h8cpqfg46i04z70w66q1-cryptsetup-2.3.3
  /nix/store/f6r3yar1zx1zrll52wmf300h8k8gibk8-systemd-246
  /nix/store/jx426ijxsp5wn3r1sila3mr6138wqga6-liburcu-0.12.1
  /nix/store/npmvy499v82h2lkdy7lb7592vl4rvddz-bcachefs-tools-2020-08-25
  /nix/store/qnfy2855rhr9nz5wlmjc2cfx4ch7ncq7-libscrypt-1.21
copying path '/nix/store/qnfy2855rhr9nz5wlmjc2cfx4ch7ncq7-libscrypt-1.21' from 'https://cache.nixos.org'...
copying path '/nix/store/jx426ijxsp5wn3r1sila3mr6138wqga6-liburcu-0.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/415z4csskvxvi80lvi16v23rnp5086sx-systemd-246' from 'https://cache.nixos.org'...
copying path '/nix/store/3ik0icsycx1ppawiji899iq8f1a7qmc8-lvm2-2.03.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7wrjzpn5vva1h8cpqfg46i04z70w66q1-cryptsetup-2.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/f6r3yar1zx1zrll52wmf300h8k8gibk8-systemd-246' from 'https://cache.nixos.org'...
copying path '/nix/store/npmvy499v82h2lkdy7lb7592vl4rvddz-bcachefs-tools-2020-08-25' from 'https://cache.nixos.org'...
/nix/store/npmvy499v82h2lkdy7lb7592vl4rvddz-bcachefs-tools-2020-08-25
```
