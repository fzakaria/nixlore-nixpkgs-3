From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Thu, 27 Jun 2019 18:52:53 +0000
Message-ID: <63853.rc298321481@nixpkgs.nixlore.dev>
In-Reply-To: <63853@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r298321481
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/galario/default.nix b/pkgs/applications/science/astronomy/galario/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      Galario is a library that exploits the computing power of modern
> +      graphic cards (GPUs) to accelerate the comparison of model
> +      predictions to radio interferometer observations. Namely, it
> +      speeds up the computation of the synthetic visibilities given a
> +      model image (or an axisymmetric brightness profile) and their
> +      comparison to the observations.
> +    '';
> +    homepage = https://mtazzari.github.io/galario/;

We're probably going to deprecate unquoted URLs if RFC 45 is approved.

```suggestion
    homepage = "https://mtazzari.github.io/galario/";
```
