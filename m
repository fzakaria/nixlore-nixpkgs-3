From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 14 May 2020 17:54:34 +0000
Message-ID: <76653.rc425326905@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc425102445@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc425102445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r425326905
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,94 @@
> [...]
> +```
> +
> +or
> +
> +```
> +agda.withPackages (p: [ p.standard-library ])
> +```
> +

My reasoning to add this is to erradicate the difference in the docs where it first says "there are three ways to do libraries", and then only two examples are shown.
