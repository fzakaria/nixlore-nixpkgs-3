From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Tue, 15 Dec 2026 19:10:38 +0000
Message-ID: <557450.rc4935216025@nixpkgs.nixlore.dev>
In-Reply-To: <557450.rc4121202559@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.rc4121202559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r4935216025
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brokkr-flash/package.nix b/pkgs/by-name/br/brokkr-flash/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    owner = "Gabriel2392";
> +    repo = "brokkr-flash";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Tz/PFreOvxBSfTeMnVyK4dLKr9A7BcnddoBqlSSNwcY=";
> +  };
> +
> +  patches = [
> +    ./fix-cmake-install.patch

Addressed this in my review
