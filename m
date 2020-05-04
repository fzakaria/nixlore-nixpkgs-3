From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Mon, 04 May 2020 06:34:23 +0000
Message-ID: <75435.c623284102@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-623284102
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated this PR:
> 
>     * Rebased on latest master
> 
>     * Cleaned up new derivation `libpam-wrapper` using the upstream version (and not the fork made by `fprintd` developers)
> 
> 
> The issue @LEXUGE mentionned has been fixed [by this commit](https://gitlab.freedesktop.org/libfprint/fprintd/-/commit/fd733e55be8f407bf849b557d03dc2fa41e66907). I don't know if I should add it as a patch over the 1.90.1 version or simply wait for the 2.0 release.

Yes, I filed an issue and it has been fixed.
