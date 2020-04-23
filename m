From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Azure version of NixOS blob
Date: Thu, 23 Apr 2020 10:53:30 +0000
Message-ID: <36262.c618332534@nixpkgs.nixlore.dev>
In-Reply-To: <36262@nixpkgs.nixlore.dev>
References: <36262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36262#issuecomment-618332534
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now on ubuntu but get

```
sundials@sundials:~/nixpkgs/nixos/maintainers/scripts/azure-new$ ./upload-image.sh ./examples/basic/image.nix
+ image_nix=./examples/basic/image.nix
+ nix-build ./examples/basic/image.nix --out-link azure
error: The option `virtualisation.azureImage' defined in `/home/sundials/nixpkgs/nixos/maintainers/scripts/azure-new/examples/basic/system.nix' does not exist.
(use '--show-trace' to show detailed location information)
```
