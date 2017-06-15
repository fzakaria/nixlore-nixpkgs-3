From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Thu, 15 Jun 2017 20:53:24 +0000
Message-ID: <26073.rc122310416@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc121554490@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc121554490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122310416
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -295,6 +295,7 @@
>        aria2 = 277;
>        clickhouse = 278;
>        rslsync = 279;
> +      piwik = 280;

Sounds good to me. If it turns out that a static uid makes more sense, it can always be added later (the other way 'round is a little harder).
