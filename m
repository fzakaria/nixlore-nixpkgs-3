From: "shadow-x78" <shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbiscreen: init at 0.53.4
Date: Thu, 17 Dec 2026 23:05:07 +0000
Message-ID: <603919.rc4970490399@nixpkgs.nixlore.dev>
In-Reply-To: <603919.rc4969992270@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev> <603919.rc4969992270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919#discussion_r4970490399
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Turn Android devices into high-performance secondary monitors for Linux";
> +    homepage = "https://orbiscreen.com";
> +    changelog = "https://github.com/shadow-x78/orbiscreen/releases";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ ];

Added a separate first commit `maintainers: add shadow-x78` updating `maintainers/maintainer-list.nix`, and listed `lib.maintainers.shadow-x78` in `meta.maintainers`.
