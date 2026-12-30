From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: reword meta prose
Date: Wed, 30 Dec 2026 12:33:22 +0000
Message-ID: <576829.rc5098030472@nixpkgs.nixlore.dev>
In-Reply-To: <576829.rc5097128403@nixpkgs.nixlore.dev>
References: <576829@nixpkgs.nixlore.dev> <576829.rc5097128403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576829#discussion_r5098030472
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -5,7 +5,7 @@ Like [`stdenv.mkDerivation`](#sec-using-stdenv), each of these build helpers cre
>  
>  ## Arguments with finalAttrs {#trivial-builder-finalAttrs}
>  
> -In parameters that reference this section, you may either pass the value itself,
> +In parameters that support `finalAttrs`, you may either pass the value itself,

It's not a function name. Final attrs is a concept. 
I want to see later if we can automatically link keywords / glossary terms. Unclear yet what syntax we need here. I'd prefer to make this a second pass
