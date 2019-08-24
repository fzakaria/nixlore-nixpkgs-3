From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-syzygy: init at 1.0.1
Date: Sat, 24 Aug 2019 10:01:06 +0000
Message-ID: <67353.rc317352554@nixpkgs.nixlore.dev>
In-Reply-To: <67353.patch.1477e101e346@nixpkgs.nixlore.dev>
References: <67353@nixpkgs.nixlore.dev> <67353.patch.1477e101e346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67353#discussion_r317352554
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/system-syzygy/default.nix b/pkgs/games/system-syzygy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      --subst-var-by bin $out/bin/syzygy
> +  '';
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "A puzzle game, in the style of Cliff Johnson's The Fool's Errand and 3 in Three, and of Andrew Plotkin's System's Twilight.";
> +    homepage = "https://mdsteele.games/syzygy";
> +    license = licenses.gpl;

```suggestion
    license = licenses.gpl3;
```
