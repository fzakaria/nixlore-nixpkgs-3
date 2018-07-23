From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revelation: init at 0.4.14
Date: Mon, 23 Jul 2018 20:36:13 +0000
Message-ID: <44022.rc204545521@nixpkgs.nixlore.dev>
In-Reply-To: <44022.patch.f2c16e3ff9f7@nixpkgs.nixlore.dev>
References: <44022@nixpkgs.nixlore.dev> <44022.patch.f2c16e3ff9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44022#discussion_r204545521
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/revelation/default.nix b/pkgs/applications/misc/revelation/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapPythonPrograms
> +  '';
> +
> +  meta = {
> +    description = "A password manager for the GNOME desktop, released under the GNU GPL license";

The "released under the GNU GPL license" is somehow redundant.
