From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moe: init at 1.9
Date: Fri, 08 Sep 2017 17:40:54 +0000
Message-ID: <29114.rc137848545@nixpkgs.nixlore.dev>
In-Reply-To: <29114.rc137846509@nixpkgs.nixlore.dev>
References: <29114@nixpkgs.nixlore.dev> <29114.rc137846509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29114#discussion_r137848545
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/moe/default.nix b/pkgs/applications/editors/moe/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      once), block operations, automatic indentation, word wrapping, file name
> +      completion, directory browser, duplicate removal from prompt histories,
> +      delimiter matching, text conversion from/to UTF-8, romanization, etc.
> +    '';
> +    homepage = http://www.gnu.org/software/moe/;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = platforms.unix;

Is it triggered only in clang?
