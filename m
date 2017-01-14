From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 14 Jan 2017 20:37:23 +0000
Message-ID: <21243.rc96123909@nixpkgs.nixlore.dev>
In-Reply-To: <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev> <21243.patch.87982644d20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#discussion_r96123909
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -0,0 +1,99 @@
> [...]
> +</section>
> +
> +
> +
> +<section xml:id="sec-overlays-layout">
> +<title>Overlays Layout</title>
> +
> +<para>An overlay is a Nix expression, which is a function which accepts 2

This is a little confusing, I might say something like:
```
Overlays are expressed as Nix functions which accept 2 arguments and return an updated package set.
```
