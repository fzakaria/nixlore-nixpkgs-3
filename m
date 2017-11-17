From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nghttpx: add module for the nghttpx proxy server
Date: Fri, 17 Nov 2017 08:06:34 +0000
Message-ID: <31680.rc151622874@nixpkgs.nixlore.dev>
In-Reply-To: <31680.rc151497058@nixpkgs.nixlore.dev>
References: <31680@nixpkgs.nixlore.dev> <31680.rc151497058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31680#discussion_r151622874
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
> @@ -132,7 +132,7 @@
>        type        = lib.types.int;
>        default     = 0;
>        description = ''
> -        Set maximum number of open files (RLIMIT_NOFILE) to <N>. If 0

I noticed it, when adding the service to my `configuration.nix` because this triggers a manual rebuild.
I can be also build using: https://nixos.wiki/wiki/Contributing_to_Nix_documentation#How_to_build_the_NixOS_manual
