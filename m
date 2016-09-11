From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 impurities break some apps, reporting symbol lookup errors
Date: Sun, 11 Sep 2016 20:13:04 +0000
Message-ID: <17448.c246201637@nixpkgs.nixlore.dev>
In-Reply-To: <17448@nixpkgs.nixlore.dev>
References: <17448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17448#issuecomment-246201637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git co master
$ nix-build -Q -A kde5.konsole
/nix/store/71j4s0047w2mihknqfz945ixnri73pl7-konsole-16.08.0
$ cat ./result/nix-support/propagated-user-env-packages
 /nix/store/pzjw9nlr5v2718iva2jw2mci4klc3d8i-konsole-16.08.0 /nix/store/2vbidlnwwr6vkv7lg34swa6wx2jjniyd-kdelibs4support-5.24.0 /nix/store/d8zny1cqfhgmqmxysk5vgsx4xb2nrq2a-kcoreaddons-5.24.0 /nix/store/sfhp1j0nmdp002cj7yf0ahwdsh25p0v0-shared-mime-info-1.7 /nix/store/8bjcx5qi01qq4l1x7fmkfvwp09k0pq6h-kded-5.24.0 /nix/store/gs3d66y8q4gindzxx08n98nlm9zwvcgk-kinit-5.24.0 /nix/store/brll0a0972hrdndm63h339fjn2wisxy5-kio-5.24.0 /nix/store/ghwrdzwii2v2whg8879pnwkwsai2prb1-breeze-icons-5.24.0 /nix/store/n57dxiv3sxgkawicki49g4s2b6nqvrk0-kglobalaccel-5.24.0 /nix/store/4w7hmk0qdn58w92vqmhsj5dl8pp2g871-kjobwidgets-5.24.0 /nix/store/cnwqsp77ifgb763faqvn0ha5qq9q4hij-knotifications-5.24.0 /nix/store/9456ivhskzi9a8cpyb60mlx6n0d4fqjj-phonon-qt5-4.9.0 /nix/store/769dxl9429yi1a1ir65hjpx153z51axa-kwallet-5.24.0 /nix/store/mk5by4l8ln6l6jp2ij0yd3dzb2w8dfd5-network-manager-1.2.2
```
