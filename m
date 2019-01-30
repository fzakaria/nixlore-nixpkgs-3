From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 3.4.6 -> 3.4.8
Date: Wed, 30 Jan 2019 22:29:15 +0000
Message-ID: <54933.rc252464664@nixpkgs.nixlore.dev>
In-Reply-To: <54933.patch.0f3ecc630c93@nixpkgs.nixlore.dev>
References: <54933@nixpkgs.nixlore.dev> <54933.patch.0f3ecc630c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54933#discussion_r252464664
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/Gemfile.lock b/pkgs/applications/version-management/redmine/Gemfile.lock
> @@ -1,71 +1,71 @@
> [...]
>        tzinfo (~> 1.1)
> -    addressable (2.5.2)
> +    addressable (2.6.0)
>        public_suffix (>= 2.0.2, < 4.0)
>      arel (6.0.4)
>      builder (3.2.3)
> -    capybara (3.9.0)
> +    capybara (2.18.0)

Do you know why `capybara` has been downgraded here? And its dependencies as a consequence.
