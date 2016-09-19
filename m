From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtlwifi_new: init at 2016-09-12
Date: Mon, 19 Sep 2016 00:41:35 +0000
Message-ID: <18751.rc79319404@nixpkgs.nixlore.dev>
In-Reply-To: <18751.patch.52dd3230475e@nixpkgs.nixlore.dev>
References: <18751@nixpkgs.nixlore.dev> <18751.patch.52dd3230475e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18751#discussion_r79319404
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtlwifi_new/default.nix b/pkgs/os-specific/linux/rtlwifi_new/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cp ./rtl8821ae/rtl8821ae.ko ${modDestDir}/rtl8821ae
> +
> +    xz -f ${modDestDir}/*.ko
> +    xz -f ${modDestDir}/btcoexist/*.ko
> +    xz -f ${modDestDir}/rtl8*/*.ko
> +  '';
> +
> +  meta = {

Missing `license` field
