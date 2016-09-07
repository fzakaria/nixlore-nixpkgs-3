From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Firefox and Java in Firefox
Date: Wed, 07 Sep 2016 20:21:35 +0000
Message-ID: <13221.c245404526@nixpkgs.nixlore.dev>
In-Reply-To: <13221@nixpkgs.nixlore.dev>
References: <13221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13221#issuecomment-245404526
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for the NixOS manual, we have Appendix A, which lists and documents each configuration option. Is there no such documentation for `nixpkgs.config`?

From the NixOS Manual, Appendix A:

> nixpkgs.config
> 
>    The configuration of the Nix Packages collection. (For details, see the Nixpkgs documentation.) It allows you to set package configuration options, and to override packages globally through the packageOverrides option. The latter is a function that takes as an argument the original Nixpkgs, and must evaluate to a set of new or overridden packages.
