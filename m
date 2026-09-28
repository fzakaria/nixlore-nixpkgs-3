From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brokkr-flash: init at 2.5.0
Date: Mon, 28 Sep 2026 10:41:18 +0000
Message-ID: <557450.rc4121202559@nixpkgs.nixlore.dev>
In-Reply-To: <557450.patch.5cafec6ccf15@nixpkgs.nixlore.dev>
References: <557450@nixpkgs.nixlore.dev> <557450.patch.5cafec6ccf15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557450#discussion_r4121202559
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260928104118.ef1RuWXbuLzOiwVDTVr9MtjbI-dt2HvqcHeGyyfNRfQ@z>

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

Could you add a comment here explaining what this patch does and why we need it
