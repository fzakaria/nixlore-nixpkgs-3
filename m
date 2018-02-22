From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 22 Feb 2018 19:18:04 +0000
Message-ID: <34028.rc170064332@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165255883@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165255883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170064332
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo-doc.xml b/nixos/modules/services/web-apps/matomo-doc.xml
> @@ -2,45 +2,45 @@
> [...]
> -    This module configures php-fpm as backend for piwik, optionally configuring an nginx vhost as well.
> +    Matomo is a real-time web analytics application.
> +    This module configures php-fpm as backend for Matomo, optionally configuring an nginx vhost as well.
>    </para>
> 
>    <para>
> -    An automatic setup is not suported by piwik, so you need to configure piwik itself in the browser-based piwik setup.
> +    An automatic setup is not suported by Matomo, so you need to configure Matomo itself in the browser-based Matomo setup.

That's as expected, the setup would only come up again if the data was not imported. :slightly_smiling_face:
