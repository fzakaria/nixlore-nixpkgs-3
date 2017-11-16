From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nghttpx: add module for the nghttpx proxy server
Date: Thu, 16 Nov 2017 18:23:08 +0000
Message-ID: <31680.rc151497058@nixpkgs.nixlore.dev>
In-Reply-To: <31680.patch.011b4609d908@nixpkgs.nixlore.dev>
References: <31680@nixpkgs.nixlore.dev> <31680.patch.011b4609d908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31680#discussion_r151497058
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
> @@ -132,7 +132,7 @@
>        type        = lib.types.int;
>        default     = 0;
>        description = ''
> -        Set maximum number of open files (RLIMIT_NOFILE) to <N>. If 0

@Mic92 how did you check this so I can know to fix this sort of thing in the future?
