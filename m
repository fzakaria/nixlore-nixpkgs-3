From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.47 -> 2.0.50
Date: Sat, 17 Mar 2018 09:12:38 +0000
Message-ID: <37235.c373905979@nixpkgs.nixlore.dev>
In-Reply-To: <37235@nixpkgs.nixlore.dev>
References: <37235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37235#issuecomment-373905979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37235&attempt_id=39305424-ab27-40a7-a1bd-19899109e76a)

Attempted: anki

Partial log (click to expand)
```
vidix/pci_dev_ids.c:9:33: warning: 'dev_lst_001a' defined but not used [-Wunused-const-variable=]
 static const struct device_id_s dev_lst_001a[] = {
                                 ^~~~~~~~~~~~
vidix/pci_dev_ids.c:6:33: warning: 'dev_lst_0000' defined but not used [-Wunused-const-variable=]
 static const struct device_id_s dev_lst_0000[] = {
                                 ^~~~~~~~~~~~
builder for '/nix/store/3yr9fqhpr3mmfbiz65b61msbk6vdp126-mplayer-1.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/kyb7nf9kb1413b37xyr2wijskicb1isc-fix-paths.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h15q4f83yb6kdaqh1cy3yz3ciaqs8v4p-anki-2.0.50.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/h15q4f83yb6kdaqh1cy3yz3ciaqs8v4p-anki-2.0.50.drv' failed
```
