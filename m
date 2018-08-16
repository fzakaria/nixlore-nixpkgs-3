From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20180312 -> 20180807 and iucode-tool: init at 2.3.1
Date: Thu, 16 Aug 2018 08:00:27 +0000
Message-ID: <45101.rc210507489@nixpkgs.nixlore.dev>
In-Reply-To: <45101.patch.fda7df678ddc@nixpkgs.nixlore.dev>
References: <45101@nixpkgs.nixlore.dev> <45101.patch.fda7df678ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45101#discussion_r210507489
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/microcode/iucode-tool.nix b/pkgs/os-specific/linux/microcode/iucode-tool.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo   = "iucode-tool";
> +    rev    = "v${version}";
> +    sha256 = "04dlisw87dd3q3hhmkqc5dd58cp22fzx3rzah7pvcyij135yjc3a";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  enableParallalBuilding = true;

Typo.
