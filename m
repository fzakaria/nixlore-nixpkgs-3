From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add Profpatsch to various paths
Date: Thu, 07 Sep 2017 10:35:59 +0000
Message-ID: <29061.rc137504138@nixpkgs.nixlore.dev>
In-Reply-To: <29061.rc137498411@nixpkgs.nixlore.dev>
References: <29061@nixpkgs.nixlore.dev> <29061.rc137498411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29061#discussion_r137504138
X-GitHub-Login: vcunat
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

Well, I believe our current use of `CODEOWNERS` is mainly for people to express interest in being pinged (automatically) about changes in some files, even though the feature [*can* be used](https://github.com/blog/2392-introducing-code-owners) in much stronger ways.
