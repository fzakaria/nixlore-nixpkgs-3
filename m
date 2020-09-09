From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Wed, 09 Sep 2020 07:12:03 +0000
Message-ID: <79370.rc485387555@nixpkgs.nixlore.dev>
In-Reply-To: <79370.rc485214480@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev> <79370.rc485214480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#discussion_r485387555
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,7 +4,114 @@ with lib;
> [...]
> +                                  pps {
> +                                          compatible = "pps-gpio";
> +                                          status = "okay";
> +                                  };
> +                          };
> +                  };
> +          };
> +        '';

No it isn't - it's a sample of a (dts) Device Tree Source file.
