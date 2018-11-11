From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-latexdiff: 1.1.2 -> 1.3.0
Date: Sun, 11 Nov 2018 13:24:06 +0000
Message-ID: <50217.rc232487803@nixpkgs.nixlore.dev>
In-Reply-To: <50217.patch.f56c912cff0d@nixpkgs.nixlore.dev>
References: <50217@nixpkgs.nixlore.dev> <50217.patch.f56c912cff0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50217#discussion_r232487803
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/git-latexdiff/shebang.patch b/pkgs/tools/typesetting/git-latexdiff/shebang.patch
> @@ -6,5 +6,5 @@ Fix for https://gitlab.com/git-latexdiff/git-latexdiff/issues/8
>  -#! /bin/bash
>  +#!/usr/bin/env bash
> 
> - # Main author: Matthieu Moy <Matthieu.Moy@imag.fr> (2012 - 2015)

This whole patch should be replaced by `patchShebangs src/git-latexdiff`.
