From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Sun, 10 May 2020 06:44:12 +0000
Message-ID: <87450.rc422597010@nixpkgs.nixlore.dev>
In-Reply-To: <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev> <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#discussion_r422597010
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -36,129 +36,202 @@ The Nix and NixOS manuals explain how packages are generally installed. In the
> [...]
> +#!/usr/bin/env python3
> +import numpy as np
> +a = np.array([1,2])
> +b = np.array([3,4])
> +print(f"The dot product of {a} and {b} is: {np.dot(a, b)}")
>  ```
> -opens a shell from which you can launch the interpreter
> +Executing this script requires a python3 that has numpy. Using what we learned

`python3` and `numpy`
