From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] do-agent: init at 3.5.6
Date: Sun, 22 Sep 2019 16:51:07 +0000
Message-ID: <69186.rc326910056@nixpkgs.nixlore.dev>
In-Reply-To: <69186.patch.4fd8034b7df4@nixpkgs.nixlore.dev>
References: <69186@nixpkgs.nixlore.dev> <69186.patch.4fd8034b7df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69186#discussion_r326910056
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/do-agent/default.nix b/pkgs/servers/monitoring/do-agent/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  name = "do-agent-${version}";

please use pname
