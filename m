From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-option: don't abort in case of evaluation errors
Date: Tue, 10 Jul 2018 23:36:32 +0000
Message-ID: <43147.rc201527729@nixpkgs.nixlore.dev>
In-Reply-To: <43147.patch.6f72b6360190@nixpkgs.nixlore.dev>
References: <43147@nixpkgs.nixlore.dev> <43147.patch.6f72b6360190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43147#discussion_r201527729
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option.sh b/nixos/modules/installer/tools/nixos-option.sh
> @@ -87,7 +92,6 @@ EOF
>  ' <<EOF
>  $result
>  EOF
> -      return 1;

Why was this removed?
