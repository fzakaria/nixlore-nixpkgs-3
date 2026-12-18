From: "jim-ww" <jim-ww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Fri, 18 Dec 2026 18:20:08 +0000
Message-ID: <554077.rc4981539317@nixpkgs.nixlore.dev>
In-Reply-To: <554077.rc4975796934@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.rc4975796934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4981539317
X-GitHub-Login: jim-ww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  subPackages = [ "." ];
> +
> +  __structuredAttrs = true;
> +
> +  env.CGO_ENABLED = 1;
> +
> +  ldflags = [ "-X github.com/jim-ww/kage/version.Version=${finalAttrs.version}" ];

done, thanks for the review!
