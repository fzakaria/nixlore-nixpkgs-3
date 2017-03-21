From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: add buildPythonPackage.overridePythonPackage method.
Date: Tue, 21 Mar 2017 16:26:15 +0000
Message-ID: <24155.rc107203691@nixpkgs.nixlore.dev>
In-Reply-To: <24155.patch.498c59571dd1@nixpkgs.nixlore.dev>
References: <24155@nixpkgs.nixlore.dev> <24155.patch.498c59571dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24155#discussion_r107203691
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -422,8 +422,8 @@ and in this case the `python35` interpreter is automatically used.
>  
>  ### Interpreters
>  
> -Versions 2.6, 2.7, 3.3, 3.4 and 3.5 of the CPython interpreter are available as respectively
> -`python26`, `python27`, `python33`, `python34` and `python35`. The PyPy interpreter
> +Versions 2.7, 3.3, 3.4, 3.5 and 3.6 of the CPython interpreter are available as
> +respectively `python27`, `python33`, `python34`, `python35` and `python36`. The PyPy interpreter

I would back port this commit.
