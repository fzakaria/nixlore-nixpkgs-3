From: "faretek1" <faretek1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-thumbnailer-apk: init at 2.0
Date: Thu, 24 Dec 2026 10:14:17 +0000
Message-ID: <603413.rc5044977113@nixpkgs.nixlore.dev>
In-Reply-To: <603413.rc5023852368@nixpkgs.nixlore.dev>
References: <603413@nixpkgs.nixlore.dev> <603413.rc5023852368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603413#discussion_r5044977113
X-GitHub-Login: faretek1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix b/pkgs/by-name/kd/kde-thumbnailer-apk/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "z3ntu";
> +    repo = "kde-thumbnailer-apk";
> +    rev = "v${version}";

done
