From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Sun, 10 May 2020 06:48:57 +0000
Message-ID: <87450.rc422597511@nixpkgs.nixlore.dev>
In-Reply-To: <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev> <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#discussion_r422597511
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -312,7 +433,7 @@ Our example, `toolz`, does not have any dependencies on other Python packages or
>  system libraries. According to the manual, `buildPythonPackage` uses the
>  arguments `buildInputs` and `propagatedBuildInputs` to specify dependencies. If
>  something is exclusively a build-time dependency, then the dependency should be
> -included as a `buildInput`, but if it is (also) a runtime dependency, then it
> +included as a `buildInputs`, but if it is (also) a runtime dependency, then it

"included in" instead of "included as a"
