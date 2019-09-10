From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 01:36:37 +0000
Message-ID: <68020.rc322520157@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.72d2e0f0f489@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.72d2e0f0f489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322520157
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-doc-tools/parameters.xsl b/pkgs/tools/misc/nix-doc-tools/parameters.xsl
> @@ -0,0 +1,194 @@
> +<?xml version='1.0'?>
> +<xsl:stylesheet
> + xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
> + xmlns:d="http://docbook.org/ns/docbook"
> + version="1.0">

Add `xmlns="http://www.w3.org/1999/xhtml"` to avoid tons of empty `xmlns` attributes.
