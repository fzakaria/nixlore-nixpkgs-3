From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: init at 3.0.0b3
Date: Fri, 31 Aug 2018 03:58:36 +0000
Message-ID: <45632.rc214239606@nixpkgs.nixlore.dev>
In-Reply-To: <45632.patch.bfb14fbe7203@nixpkgs.nixlore.dev>
References: <45632@nixpkgs.nixlore.dev> <45632.patch.bfb14fbe7203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45632#discussion_r214239606
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "thonny";
> +  name = "${pname}-${version}";
> +  version = "3.0.0b3";
> +
> +  src = fetchFromBitbucket {
> +    owner = "plas";
> +    repo = pname;
> +    #rev = version;

Please remove comment.
