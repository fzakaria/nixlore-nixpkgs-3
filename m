From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ical2org: init at v.1.1.5
Date: Sun, 17 Jun 2018 21:40:42 +0000
Message-ID: <42141.rc195942264@nixpkgs.nixlore.dev>
In-Reply-To: <42141.patch.976828f36aaa@nixpkgs.nixlore.dev>
References: <42141@nixpkgs.nixlore.dev> <42141.patch.976828f36aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42141#discussion_r195942264
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ical2org/default.nix b/pkgs/tools/misc/ical2org/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Convert an iCal file to org agenda format, optionally deduplicating entries.";
> +    homepage = https://github.com/rjhorniii/ical2org;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ swflint ];
> +    platforms = platforms.unix;
> +  }

missing a semicolon here
