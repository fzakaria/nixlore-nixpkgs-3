From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not install the lastes version of a package
Date: Sun, 23 Sep 2018 12:29:11 +0000
Message-ID: <47215.c423812998@nixpkgs.nixlore.dev>
In-Reply-To: <47215@nixpkgs.nixlore.dev>
References: <47215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47215#issuecomment-423812998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs version in your "technical details" only contain one version - 5.13.5, so that will be installed unless you've done some hacks.  Possible problems I can anticipate:
1. you had also an older version installed via `nix-env`, or
2. we still have some qt/plasma plugin-like problems where absolute paths get cached by the packages.
