From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Work on Haskell GHC wrapping.
Date: Tue, 30 Sep 2014 08:36:52 +0000
Message-ID: <4065.c57282901@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065#issuecomment-57282901
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexanderkjeldaas , thanks for having a look at the proposed changes. 
NIX_GHC_PACKAGE_PATH will only be exposed in ghcPlain. The wrapper around GHC then binds that variable.
So the variable is only intended for the wrapping of GHC in the nix package management.
Do you think that exposing the variable in ghcPlain should be avoided as well?
