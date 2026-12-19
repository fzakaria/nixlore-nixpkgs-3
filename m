From: "wwinnett" <wwinnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skani: init at 0.4.0
Date: Sat, 19 Dec 2026 05:18:55 +0000
Message-ID: <604484.rc4986358625@nixpkgs.nixlore.dev>
In-Reply-To: <604484.rc4986041216@nixpkgs.nixlore.dev>
References: <604484@nixpkgs.nixlore.dev> <604484.rc4986041216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604484#discussion_r4986358625
X-GitHub-Login: wwinnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skani/package.nix b/pkgs/by-name/sk/skani/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Accurate, fast average nucleotide identity (ANI) calculation for MAGs, genomes, and databases";
> +    homepage = "https://github.com/bluenote-1577/skani";
> +    changelog = "https://github.com/bluenote-1577/skani/releases/tag/v${finalAttrs.version}";

Hi Evan, 
I updated from version to tag.

Best,
W.W
