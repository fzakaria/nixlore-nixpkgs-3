From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 01:00:56 +0000
Message-ID: <65397.rc310846183@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309767676@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309767676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310846183
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +  ###### interface
> +  options.services.sympa = with types; {
> +
> +    enable = mkEnableOption "Sympa mailing list manager";
> +
> +    dataDir = mkOption {
> +      type = path;
> +      default = "/var/lib/sympa";

It might be. What is the use case you were thinking of?
