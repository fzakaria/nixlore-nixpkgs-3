From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara player: init at 0.9.3
Date: Fri, 14 Oct 2016 02:42:49 +0000
Message-ID: <19509.rc83350185@nixpkgs.nixlore.dev>
In-Reply-To: <19509.rc83208486@nixpkgs.nixlore.dev>
References: <19509@nixpkgs.nixlore.dev> <19509.rc83208486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19509#discussion_r83350185
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14301,6 +14301,9 @@ in
>      vte = gnome3.vte;
>    };
>  
> +  sayonara  = callPackage ../applications/audio/sayonara {
> +    inherit (gst_all_1) gst-plugins-base gst-plugins-bad gst-plugins-ugly; };

Done! In fact I didn't know it was possible.
