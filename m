From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mayberry: init at 0.8.32
Date: Fri, 23 Oct 2026 15:25:10 +0000
Message-ID: <577043.rc4361195581@nixpkgs.nixlore.dev>
In-Reply-To: <577043.rc4349302502@nixpkgs.nixlore.dev>
References: <577043@nixpkgs.nixlore.dev> <577043.rc4349302502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577043#discussion_r4361195581
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023152510.RKY-dELhOOy70AbblyiSWDc5eucxmRM0zlAwPHWei9o@z>

> diff --git a/pkgs/by-name/ma/mayberry/package.nix b/pkgs/by-name/ma/mayberry/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Federated library branch daemon for Mayberry";
> +    homepage = "https://joinmayberry.com/";
> +    changelog = "https://github.com/SoFriendly/mayberry-branch/releases/tag/v${finalAttrs.version}";

Totally right! Thanks!
