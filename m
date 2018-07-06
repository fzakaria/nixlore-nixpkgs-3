From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-pw-mgr: init 2.3.2
Date: Fri, 06 Jul 2018 08:45:35 +0000
Message-ID: <43100.rc200587933@nixpkgs.nixlore.dev>
In-Reply-To: <43100.patch.e921aa02b198@nixpkgs.nixlore.dev>
References: <43100@nixpkgs.nixlore.dev> <43100.patch.e921aa02b198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43100#discussion_r200587933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnu-pw-mgr/default.nix b/pkgs/tools/security/gnu-pw-mgr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.gnu.org/software/gnu-pw-mgr/";
> +    description = "GNU gnu-pw-mgr is a password manager designed to make it easy to reconstruct difficult passwords when they are needed, while limiting the risk of attack.";
> +    license = with licenses; [ gpl3Plus lgpl3Plus ];
> +    platforms = platforms.all;
> +    maintainers = [ ];

Do you want to maintain this yourself? In this case please add a commit before the current one adding yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix.
