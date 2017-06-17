From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Sat, 17 Jun 2017 20:55:24 +0000
Message-ID: <26073.rc122576740@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc122572143@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc122572143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122576740
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/doc.xml b/nixos/modules/services/web-apps/doc.xml
> @@ -6,7 +6,7 @@
> 
>    <title>Piwik</title>
>    <para>
> -    Piwik is a real-time web analytics application.
> +    Piwik is a real-time web analytics web application.

It was actually intentional, as it *is* a web application for web analytics, but I admit it sounds really weird in english, adds nothing much and probably irritates the reader more than clarifies stuff. 😆 Thanks!
