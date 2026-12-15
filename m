From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Tue, 15 Dec 2026 21:26:03 +0000
Message-ID: <601905.rc4937053911@nixpkgs.nixlore.dev>
In-Reply-To: <601905.rc4904920949@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.rc4904920949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4937053911
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215212603.Y8kaOfESeJ_TGyOMc_k1Xm6e8EuKf_kDRTdZxIlwmlI@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -27,48 +19,26 @@
>    versionCheckHook,
>    nixosTests,
>    installShellFiles,
> -  fuseSupport ? false,

I think it's fine to get rid of it.
