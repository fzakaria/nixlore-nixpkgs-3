From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fcitx-engines.rime: init at 0.3.2
Date: Tue, 03 Oct 2017 11:58:34 +0000
Message-ID: <29460.rc142380600@nixpkgs.nixlore.dev>
In-Reply-To: <29460.rc142357763@nixpkgs.nixlore.dev>
References: <29460@nixpkgs.nixlore.dev> <29460.rc142357763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29460#discussion_r142380600
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/brise/default.nix b/pkgs/data/misc/brise/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      modern dialects or historical diasystems of the Chinese language.
> +    '';
> +    homepage = http://rime.im;
> +    # Note that individual packages in this collection
> +    # may be released under different licenses
> +    license = licenses.gpl3;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.mingchuan ];

Hmm, `sifmelcara` is my GitHub handle, and `mingchuan` is the name I used in git commit messages.
However, I can change my name in lib/maintainers.nix so that people can easily ping me on GitHub.
