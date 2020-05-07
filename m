From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: init at 1.1.61.0
Date: Thu, 07 May 2020 13:25:58 +0000
Message-ID: <87165.rc421501383@nixpkgs.nixlore.dev>
In-Reply-To: <87165.patch.9566c742e27a@nixpkgs.nixlore.dev>
References: <87165@nixpkgs.nixlore.dev> <87165.patch.9566c742e27a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87165#discussion_r421501383
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchurl, autoPatchelfHook, dpkg, awscli }:
> +stdenv.mkDerivation rec {
> +  name = "ssm-session-manager-plugin-${version}";

```suggestion
  pname = "ssm-session-manager-plugin";
```
