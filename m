From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublimeMerge: init at 1058
Date: Wed, 26 Sep 2018 01:42:15 +0000
Message-ID: <47378.rc220405001@nixpkgs.nixlore.dev>
In-Reply-To: <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev> <47378.patch.8b8cf2453796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378#discussion_r220405001
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sublime-merge/packages.nix b/pkgs/development/tools/sublime-merge/packages.nix
> @@ -0,0 +1,11 @@
> [...]
> +  common = opts: callPackage (import ./common.nix opts);
> +in
> +  rec {
> +    sublimeMerge = common {
> +      buildVersion = "1058";
> +      x64sha256 = "1yj3cg3z9421h36mgjprr94p4m0i4hl4ndi215bfp1i1b02rrva8";
> +    } {};
> +  }

Missing `\n` on the last line.
