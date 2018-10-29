From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] standardnotes: init at 2.3.12
Date: Mon, 29 Oct 2018 09:46:36 +0000
Message-ID: <49370.rc228855869@nixpkgs.nixlore.dev>
In-Reply-To: <49370.rc228855489@nixpkgs.nixlore.dev>
References: <49370@nixpkgs.nixlore.dev> <49370.rc228855489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49370#discussion_r228855869
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/standardNotes.nix b/pkgs/applications/editors/standardnotes/standardNotes.nix
> @@ -0,0 +1,30 @@
> [...]
> +    chmod +x $out/bin/standardnotes $out/standardNotes.AppImage
> +   '';
> +
> +
> +  meta = {
> +    description = "File Manager and User Shell for the GNU Project";
> +    homepage = https://standardnotes.org;
> +    license = "AGPL3.0";

Indeed, nice catch!
