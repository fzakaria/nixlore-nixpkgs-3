From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: python: fixing mistake in venv example
Date: Sat, 01 Feb 2020 21:10:13 +0000
Message-ID: <78953.rc373802558@nixpkgs.nixlore.dev>
In-Reply-To: <78953.patch.a9d5dd692963@nixpkgs.nixlore.dev>
References: <78953@nixpkgs.nixlore.dev> <78953.patch.a9d5dd692963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78953#discussion_r373802558
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1061,11 +1061,11 @@ in pkgs.mkShell rec {
>      pythonPackages.numpy
>      pythonPackages.requests
>  
> -    # the following packages are related to the dependencies of your python
> +    # The following packages exemplify dependencies of your python

I'm not a native english speaker, I may be wrong but this sentece feels awfully long. Can you consider adding some punctuation or breaking it up?
