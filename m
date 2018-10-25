From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 12:41:00 +0000
Message-ID: <47684.rc228155763@nixpkgs.nixlore.dev>
In-Reply-To: <47684.patch.3783f2d51054@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.patch.3783f2d51054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228155763
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +      };
> +      testScript = ''
> +        $machine->succeed("hello");
> +      '';
> +    });
> +
> +  }
> +)

What’s this file for?
