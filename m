From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qemu CVEs
Date: Fri, 20 Jan 2017 11:47:39 +0000
Message-ID: <22001.rc97057976@nixpkgs.nixlore.dev>
In-Reply-To: <22001.patch.9f1514f086e9@nixpkgs.nixlore.dev>
References: <22001@nixpkgs.nixlore.dev> <22001.patch.9f1514f086e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22001#discussion_r97057976
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -145,8 +145,28 @@ stdenv.mkDerivation rec {
>      })
>      (fetchpatch {
>        name = "qemu-CVE-2016-9921_9922.patch";
> -      url = "http://git.qemu.org/?p=qemu.git;a=commit;h=4299b90e9ba9ce5ca9024572804ba751aa1a7e70";
> -      sha256 = "0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73";
> +      url = "http://git.qemu.org/?p=qemu.git;a=patch;h=4299b90e9ba9ce5ca9024572804ba751aa1a7e70";

👍
