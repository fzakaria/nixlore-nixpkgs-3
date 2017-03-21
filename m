From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: add buildPythonPackage.overridePythonPackage method.
Date: Tue, 21 Mar 2017 16:26:00 +0000
Message-ID: <24155.rc107203624@nixpkgs.nixlore.dev>
In-Reply-To: <24155.patch.498c59571dd1@nixpkgs.nixlore.dev>
References: <24155@nixpkgs.nixlore.dev> <24155.patch.498c59571dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24155#discussion_r107203624
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -3,7 +3,7 @@
>  ## User Guide
>  
>  Several versions of Python are available on Nix as well as a high amount of
> -packages. The default interpreter is CPython 3.5.
> +packages. The default interpreter is CPython 2.7.

I would back port this commit.
