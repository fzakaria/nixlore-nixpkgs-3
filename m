From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Mon, 30 Dec 2019 02:47:52 +0000
Message-ID: <76682.rc361889011@nixpkgs.nixlore.dev>
In-Reply-To: <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r361889011
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      powered by the rsync tool.
> +      
> +      It is simple to use, fast (transfers over only changes made and not
> +      all data), safe (keeps your data safe by checking all declared directories
> +      before proceeding in any data manipulation ), reliable and fully 
> +      customizable.
> +    '';
> +    homepage = http://luckybackup.sourceforge.net/;

(nitpick) It's recommended to quote URLs now.
