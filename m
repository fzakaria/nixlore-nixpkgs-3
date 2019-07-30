From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Tue, 30 Jul 2019 07:41:54 +0000
Message-ID: <65376.rc308575295@nixpkgs.nixlore.dev>
In-Reply-To: <65376.patch.cc9fb5f01524@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev> <65376.patch.cc9fb5f01524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#discussion_r308575295
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "NixOS";
>      repo = "systemd";
> -    rev = "aa4c4d39d75ce52664cb28d569b1ceafda7b4c06";
> -    sha256 = "1ax94gzbdwdcf3wgj7f9cabdkvn2zynnnli7gkbz4isidlpis86g";
> +    rev = "6b8d75f093a0e05d9001398c81028c4b688ef801";

Please update to https://github.com/NixOS/systemd/commit/5fb35fbc783516e2014115c3488134a2afb8494c
