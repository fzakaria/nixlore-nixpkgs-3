From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sat, 29 Apr 2017 18:21:36 +0000
Message-ID: <24733.rc114058906@nixpkgs.nixlore.dev>
In-Reply-To: <24733.patch.471acd21d8b0@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev> <24733.patch.471acd21d8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#discussion_r114058906
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -0,0 +1,107 @@
> [...]
> +        bundle.
> +
> +        It will use your default Firefox profile if you're not careful
> +        even! Be careful!
> +
> +        It will clash with firefox binary if you install both. But its
> +        not a problem since you're running browsers in separate
> +        users/VMs anyway. Right? Right?

Re: impartiality: I agree with content, but wouldn't «you should run browsers in separate users/VMs anyway» be better form?
