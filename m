From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 10 Apr 2018 17:06:37 +0000
Message-ID: <28029.rc180497855@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc172694259@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc172694259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r180497855
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -10,6 +10,7 @@ var_templates_list=(
>      NIX+CXXSTDLIB_COMPILE
>      NIX+CXXSTDLIB_LINK
>      NIX+GNATFLAGS_COMPILE
> +    NIX+HARDENING_ENABLE

I've removed this line in the latest commit.
