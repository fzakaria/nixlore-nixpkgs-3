From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add Profpatsch to various paths
Date: Thu, 07 Sep 2017 11:01:26 +0000
Message-ID: <29061.rc137508575@nixpkgs.nixlore.dev>
In-Reply-To: <29061.rc137498411@nixpkgs.nixlore.dev>
References: <29061@nixpkgs.nixlore.dev> <29061.rc137498411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29061#discussion_r137508575
X-GitHub-Login: edolstra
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

Well, the name of the file, and [Github's description](https://help.github.com/articles/about-codeowners/) states it's clearly about ownership.

I didn't know that you could require review from code owners. That might be a good idea to enable.
