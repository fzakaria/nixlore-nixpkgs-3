From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Emacs packages update
Date: Thu, 03 Jan 2019 23:22:09 +0000
Message-ID: <53331.rc245165109@nixpkgs.nixlore.dev>
In-Reply-To: <53331.rc245128796@nixpkgs.nixlore.dev>
References: <53331@nixpkgs.nixlore.dev> <53331.rc245128796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53331#discussion_r245165109
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
> @@ -36,7 +36,7 @@ self:
>  
>      overrides = {
>        # upstream issue: mismatched filename
> -      ack-menu = markBroken super.ack-menu;
> +      # ack-menu = markBroken super.ack-menu;

Yes, they were omitted from the generated output.
