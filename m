From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Sat, 18 Jan 2020 11:13:41 +0000
Message-ID: <76682.rc368221541@nixpkgs.nixlore.dev>
In-Reply-To: <76682.rc365523366@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.rc365523366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r368221541
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    '';
> +    homepage = "http://luckybackup.sourceforge.net/";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = platforms.linux;
> +  };
> +}
> +  # TODO: test in Darwin

@aanderse ping!
