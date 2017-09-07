From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add Profpatsch to various paths
Date: Thu, 07 Sep 2017 14:21:13 +0000
Message-ID: <29061.rc137552551@nixpkgs.nixlore.dev>
In-Reply-To: <29061.rc137498411@nixpkgs.nixlore.dev>
References: <29061@nixpkgs.nixlore.dev> <29061.rc137498411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29061#discussion_r137552551
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -7,15 +7,26 @@
>  # For documentation on this file, see https://help.github.com/articles/about-codeowners/
>  # Mentioned users will get code review requests.
>  
> +# Boostraping and core infra
> +pkgs/stdenv/	@Ericson2314
> +pkgs/build-support/cc-wrapper/	@Ericson2314

Ah, yeah, I see it as replacement of mention bot as well.
I added myself to every file I want to be notified of when it changes.
