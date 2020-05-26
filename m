From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bppsuite: init at 2.4.1
Date: Tue, 26 May 2020 00:45:48 +0000
Message-ID: <82180.rc430107238@nixpkgs.nixlore.dev>
In-Reply-To: <82180.rc430104589@nixpkgs.nixlore.dev>
References: <82180@nixpkgs.nixlore.dev> <82180.rc430104589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82180#discussion_r430107238
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bppsuite/default.nix b/pkgs/applications/science/biology/bppsuite/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  inherit (bpp-core) meta version;
> +
> +  src = fetchFromGitHub {
> +    owner  = "BioPP";
> +    repo   = pname;
> +    rev    = "v${version}";
> +    sha256 = "1wdwcgczqbc3m116vakvi0129wm3acln3cfc7ivqnalwvi6lrpds";
> +  };

Sure, fixed.
