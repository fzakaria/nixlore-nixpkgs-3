From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: Support build on macOS
Date: Sat, 02 May 2020 11:32:59 +0000
Message-ID: <85603.rc418947445@nixpkgs.nixlore.dev>
In-Reply-To: <85603.patch.faf984d12de0@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev> <85603.patch.faf984d12de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603#discussion_r418947445
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -57,6 +57,6 @@ edk2.mkDerivation projectDscPath {
>      description = "Sample UEFI firmware for QEMU and KVM";
>      homepage = https://github.com/tianocore/tianocore.github.io/wiki/OVMF;

Please put the URL in the `homepage` field into quotes (RFC45).
