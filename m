From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 07:22:36 +0000
Message-ID: <70754.rc410038736@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.129199c9dbcb@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.129199c9dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410038736
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/ktp-accounts-kcm.nix b/pkgs/applications/kde/ktp-accounts-kcm.nix
> @@ -0,0 +1,53 @@
> [...]
> +    homepage = https://github.com/KDE/kaccounts-providers;
> +    platforms = platforms.linux;
> +
> +    license = with licenses; [
> +      gpl2
> +    ];
> +
> +    maintainers = [ {

Why not `maintainers.konstantsky`?
