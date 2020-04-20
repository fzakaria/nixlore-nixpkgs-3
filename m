From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Apr 2020 08:22:22 +0000
Message-ID: <76653.rc411186577@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc410888643@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc410888643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r411186577
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,80 @@
> [...]
> +```
> +
> +Agda will not by default use these libraries. To tell agda to use the library we have some options:
> +- Call `agda` with the library flag:
> +```
> +$ agda -l standard-library -i . MyFile.agda
> +```
> +- Write a `.agda-lib` file for the project you are working on which may look like:

Oh yes, right. I think I mixed it up with `AGDA_DIR/libraries` (https://agda.readthedocs.io/en/latest/tools/package-system.html#example-using-the-standard-library).
