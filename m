From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: use send2trash from nixpkgs
Date: Fri, 19 Oct 2018 18:51:56 +0000
Message-ID: <48718.c431462507@nixpkgs.nixlore.dev>
In-Reply-To: <48718@nixpkgs.nixlore.dev>
References: <48718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48718#issuecomment-431462507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48718&attempt_id=fe8ede21-5d22-47a5-8a9e-5f32a94e5fea)

Attempted: anki

Partial log (click to expand)
```
vidix/pci_dev_ids.c:9:33: warning: 'dev_lst_001a' defined but not used [-Wunused-const-variable=]
 static const struct device_id_s dev_lst_001a[] = {
                                 ^~~~~~~~~~~~
vidix/pci_dev_ids.c:6:33: warning: 'dev_lst_0000' defined but not used [-Wunused-const-variable=]
 static const struct device_id_s dev_lst_0000[] = {
                                 ^~~~~~~~~~~~
builder for '/nix/store/0c2d13r5ahpn2hwpxp7ag4gk701q830l-mplayer-1.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/sal5vxfcxr4dm0mhvx9rp8mx6afaaqym-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4a3kj7zn5y1j03i3kvk9zq5i5n6m754c-anki-2.0.52.drv': 2 dependencies couldn't be built
error: build of '/nix/store/4a3kj7zn5y1j03i3kvk9zq5i5n6m754c-anki-2.0.52.drv' failed
```
