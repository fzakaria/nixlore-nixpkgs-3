From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: fix bash completion
Date: Fri, 01 Jan 2027 18:04:33 +0000
Message-ID: <610108.rc5118102241@nixpkgs.nixlore.dev>
In-Reply-To: <610108.rc5117564827@nixpkgs.nixlore.dev>
References: <610108@nixpkgs.nixlore.dev> <610108.rc5117564827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610108#discussion_r5118102241
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
> @@ -47,6 +49,9 @@ php.buildComposerProject2 (finalAttrs: {
>            xz
>          ]
>        }
> +
> +    installShellCompletion --cmd composer \

Yes, you're right. Thanks!
