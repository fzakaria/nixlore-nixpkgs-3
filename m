From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: 0.3.12 -> 0.3.13
Date: Thu, 12 Mar 2020 19:44:36 +0000
Message-ID: <82420.rc391851482@nixpkgs.nixlore.dev>
In-Reply-To: <82420.patch.be5330ed2799@nixpkgs.nixlore.dev>
References: <82420@nixpkgs.nixlore.dev> <82420.patch.be5330ed2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82420#discussion_r391851482
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/default.nix b/pkgs/tools/networking/yggdrasil/default.nix
> @@ -28,10 +28,11 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    description = "An experiment in scalable routing as an encrypted IPv6 overlay network";
> +    description =

not sure why this was changed
