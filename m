From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: init at 1.1.61.0
Date: Thu, 07 May 2020 23:59:39 +0000
Message-ID: <87165.rc421860615@nixpkgs.nixlore.dev>
In-Reply-To: <87165.rc421501383@nixpkgs.nixlore.dev>
References: <87165@nixpkgs.nixlore.dev> <87165.rc421501383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87165#discussion_r421860615
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchurl, autoPatchelfHook, dpkg, awscli }:
> +stdenv.mkDerivation rec {
> +  name = "ssm-session-manager-plugin-${version}";

Fixed, thanks!
