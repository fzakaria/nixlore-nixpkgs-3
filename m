From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build GTK icon caches for some packages
Date: Mon, 12 Nov 2018 23:45:13 +0000
Message-ID: <47690.c438073059@nixpkgs.nixlore.dev>
In-Reply-To: <47690@nixpkgs.nixlore.dev>
References: <47690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47690#issuecomment-438073059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47690&attempt_id=c1152d83-e1cd-4402-9394-82656851faaf)

Attempted: maia-icon-theme, paper-icon-theme, enlightenment.efl, gnome3.gnome-themes-extra, mate.mate-icon-theme-faenza, mate.mate-themes

Partial log (click to expand)
```
/nix/store/j89hy89cbw1iqhrn5n65smb8shg2lnsl-efl-1.21.1/bin/eo_debug: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/j89hy89cbw1iqhrn5n65smb8shg2lnsl-efl-1.21.1/bin/eina-bench-cmp: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python2"
/nix/store/j89hy89cbw1iqhrn5n65smb8shg2lnsl-efl-1.21.1/lib/evas/utils/evas_generic_pdf_loader.libreoffice: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/j89hy89cbw1iqhrn5n65smb8shg2lnsl-efl-1.21.1...
/nix/store/sl4k4yy6mqz393vxnwyv31vxgjj6mf1r-maia-icon-theme-2018-02-24
/nix/store/4g31ny958anrknx264j51wcz79zcfbwa-paper-icon-theme-2018-06-24
/nix/store/j89hy89cbw1iqhrn5n65smb8shg2lnsl-efl-1.21.1
/nix/store/jpxca60yiwyfcma0fvyb7xm7a4c3d97i-gnome-themes-extra-3.28
/nix/store/bkfn0fc87yv66yd56bk9ic6ii91z13r9-mate-icon-theme-faenza-1.20.0
/nix/store/vxhnnrszy3yq4l0kj7ldpq15fm7zxjhl-mate-themes-3.22.18
```
