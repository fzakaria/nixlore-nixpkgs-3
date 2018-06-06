From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.51 -> 2.0.52
Date: Wed, 06 Jun 2018 13:44:11 +0000
Message-ID: <41582.c395073243@nixpkgs.nixlore.dev>
In-Reply-To: <41582@nixpkgs.nixlore.dev>
References: <41582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41582#issuecomment-395073243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41582&attempt_id=b824441a-48f2-49a2-baf5-9232d79d2003)

Attempted: anki

Partial log (click to expand)
```
vidix/pci_dev_ids.c:9:33: warning: 'dev_lst_001a' defined but not used [-Wunused-const-variable=]
 static const struct device_id_s dev_lst_001a[] = {
                                 ^~~~~~~~~~~~
vidix/pci_dev_ids.c:6:33: warning: 'dev_lst_0000' defined but not used [-Wunused-const-variable=]
 static const struct device_id_s dev_lst_0000[] = {
                                 ^~~~~~~~~~~~
builder for '/nix/store/0pxm04lhvzcmdlvpyvlhj0hgbbraf524-mplayer-1.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/gzg3qdyqkaz2xznk29s6njis5lvbrp2h-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hsvydkjd8qcivkps8ad92l8aixmp8sz0-anki-2.0.52.drv': 2 dependencies couldn't be built
error: build of '/nix/store/hsvydkjd8qcivkps8ad92l8aixmp8sz0-anki-2.0.52.drv' failed
```
