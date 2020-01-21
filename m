From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sta: init at 2016-01-25
Date: Tue, 21 Jan 2020 11:03:31 +0000
Message-ID: <78141.rc368937364@nixpkgs.nixlore.dev>
In-Reply-To: <78141.patch.cb8ba82f15e5@nixpkgs.nixlore.dev>
References: <78141@nixpkgs.nixlore.dev> <78141.patch.cb8ba82f15e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78141#discussion_r368937364
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sta/default.nix b/pkgs/tools/misc/sta/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "2aa2a6035dde88b24978b875e4c45e0e296f77ed";
> +    sha256 = "05804f106nb89yvdd0csvpd5skwvnr9x4qr3maqzaw0qr055mrsk";
> +  };
> +
> +  buildInputs = [ autoreconfHook ];
> +
> +  meta = with lib; {
> +    description = "Simple statistics from the command line interface (CLI), fast.";

```suggestion
    description = "Simple statistics from the command line interface (CLI), fast";
```
