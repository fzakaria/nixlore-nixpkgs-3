From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add hledger-web service/ module
Date: Mon, 20 Jan 2020 11:49:52 +0000
Message-ID: <78096.rc368507457@nixpkgs.nixlore.dev>
In-Reply-To: <78096.patch.f56089ded5e3@nixpkgs.nixlore.dev>
References: <78096@nixpkgs.nixlore.dev> <78096.patch.f56089ded5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78096#discussion_r368507457
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -0,0 +1,77 @@
> [...]
> +      type = types.commas;
> +      default = "view,add";
> +      description = ''
> +        Enable the view, add, and/or manage capabilities.
> +      '';
> +    };
> +
> +    file = mkOption {

if this was called `journalFile` it would be more self-describing
