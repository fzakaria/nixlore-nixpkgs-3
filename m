From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 14 May 2020 17:24:42 +0000
Message-ID: <76653.rc425307739@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc425102445@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc425102445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r425307739
X-GitHub-Login: alexarice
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

Ah I see, this is just adding an extra thing. I still don't think it is necessary as it occurs below as well. I'm not sure what you mean about the interface should not exist?
