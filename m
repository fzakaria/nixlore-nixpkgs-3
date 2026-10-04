From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 04 Oct 2026 18:05:12 +0000
Message-ID: <432526.rc4178725013@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4178725013
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004180512.4hy-ToX0uKvwotVrCVIO1wVGNBl52dgA2NncbskJa4U@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "sdformat";
> +    };
> +    tests.version = testers.testVersion;
> +  };
> +
> +  meta = {

Add `changelog`.

https://github.com/gazebosim/sdformat/blob/main/Changelog.md
