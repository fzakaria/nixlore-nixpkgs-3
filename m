From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: update documentation
Date: Wed, 10 Oct 2018 00:48:51 +0000
Message-ID: <48132.rc223907912@nixpkgs.nixlore.dev>
In-Reply-To: <48132.patch.24be67f474f1@nixpkgs.nixlore.dev>
References: <48132@nixpkgs.nixlore.dev> <48132.patch.24be67f474f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48132#discussion_r223907912
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -549,31 +548,31 @@ The `buildPythonPackage` function is implemented in
> [...]
> +  version = "3.3.1";
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "cf8436dc59d8695346fcd3ab296de46425ecab00d64096cebe79fb51ecb2eb93";
>    };
>  
> +  preCheck = ''

Maybe this should be a `patchPhase`?
