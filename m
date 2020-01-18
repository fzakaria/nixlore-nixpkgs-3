From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Sat, 18 Jan 2020 21:11:53 +0000
Message-ID: <76682.rc368248786@nixpkgs.nixlore.dev>
In-Reply-To: <76682.rc368224074@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.rc368224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r368248786
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +        menu/luckybackup-su.desktop menu/luckybackup.desktop \
> +        menu/net.luckybackup.su.policy src/functions.cpp \
> +        src/global.cpp src/scheduleDialog.cpp; do
> +      substituteInPlace $File --replace "/usr" "$out"
> +    done
> +  '';
> +
> +  enableParallelBuilding = true;

@aanderse OK. 

Something else?
