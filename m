From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Wed, 08 May 2019 12:59:17 +0000
Message-ID: <3382.c490475790@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-490475790
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those wondering why fetchgit normally works but their own custom fetcher isn't working, probably this: https://github.com/NixOS/nixpkgs/blob/7261ffc18e28eeecc318db5f4e34e9a3b8cef438/pkgs/build-support/fetchgit/default.nix#L64

In fact, cacert has a setup hook https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/misc/cacert/setup-hook.sh

Edit: ah, but the variables are named different.
