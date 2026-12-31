From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Thu, 31 Dec 2026 15:12:44 +0000
Message-ID: <608924.rc5110285590@nixpkgs.nixlore.dev>
In-Reply-To: <608924.rc5086849549@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev> <608924.rc5086849549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#discussion_r5110285590
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayward/package.nix b/pkgs/by-name/sw/swayward/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  systemdLibs,
> +  versionCheckHook,
> +  wayland,
> +  withDbus ? true,
> +  withDinit ? false,
> +  withScreencastSupport ? true,
> +  withSystemd ? true,
> +}:

you can mark this as resolved.
