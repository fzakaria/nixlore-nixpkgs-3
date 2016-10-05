From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvtd service: init
Date: Wed, 05 Oct 2016 23:46:57 +0000
Message-ID: <19209.rc82094435@nixpkgs.nixlore.dev>
In-Reply-To: <19209.rc81647555@nixpkgs.nixlore.dev>
References: <19209@nixpkgs.nixlore.dev> <19209.rc81647555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19209#discussion_r82094435
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urxvtd.nix b/nixos/modules/services/x11/urxvtd.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  options.services.urxvtd.enable = mkOption {
> +    type = types.bool;
> +    default = false;
> +    example = true;
> +    description = ''
> +      Enable urxvtd, the urxvt terminal daemon. To use urxvtd, run
> +      export RXVT_SOCKET=/run/user/your-uid/urxvtd-socket and then

@rnhmjoj What do you mean by "add the unit"? What command would a user enter at a shell that would do that? Sorry for my lack of knowledge
