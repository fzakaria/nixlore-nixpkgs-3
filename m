From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packr: init at 2.5.1
Date: Sat, 29 Jun 2019 23:33:05 +0000
Message-ID: <63886.rc298813638@nixpkgs.nixlore.dev>
In-Reply-To: <63886.patch.6467678b9274@nixpkgs.nixlore.dev>
References: <63886@nixpkgs.nixlore.dev> <63886.patch.6467678b9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63886#discussion_r298813638
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/packr/default.nix b/pkgs/development/libraries/packr/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  modSha256 = "0xvpk9jjcqac44s4fp0jwpljxvs0ypjwc5qfg0w90s2r7jn50fxn";
> +
> +  meta = with lib; {
> +    description = "The simple and easy way to embed static files into Go binaries";
> +    homepage = "https://github.com/gobuffalo/packr";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mmahut ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
