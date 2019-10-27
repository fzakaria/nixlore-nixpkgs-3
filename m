From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotgun: init at 2.2.0
Date: Sun, 27 Oct 2019 16:33:44 +0000
Message-ID: <72100.rc339351843@nixpkgs.nixlore.dev>
In-Reply-To: <72100.patch.e19e88756621@nixpkgs.nixlore.dev>
References: <72100@nixpkgs.nixlore.dev> <72100.patch.e19e88756621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72100#discussion_r339351843
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/shotgun/default.nix b/pkgs/tools/graphics/shotgun/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  cargoSha256 = "TL2WehcCwygLMVVrBHOX1HgVtDhgVsIgUeiadEjCj1o=";
> +
> +  meta = with stdenv.lib; {
> +    description = "Minimal X screenshot utility";
> +    homepage = https://github.com/neXromancers/shotgun;
> +    license = with licenses; [ mpl20 ];
> +    maintainer = with maintainers; [ lumi ];

```suggestion
    maintainers = with maintainers; [ lumi ];
```
