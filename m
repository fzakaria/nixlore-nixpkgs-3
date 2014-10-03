From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck is packaged twice
Date: Fri, 03 Oct 2014 17:55:36 +0000
Message-ID: <4346.c57830708@nixpkgs.nixlore.dev>
In-Reply-To: <4346@nixpkgs.nixlore.dev>
References: <4346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4346#issuecomment-57830708
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

ShellCheck was invalid license in default.nix when I was trying to add it to dev/libs/haskell subdirectory (@Fuuzetsu catched it and informed us) . Hence I sent two PR's, one to the ShellCheck git repository (which is about the license update and it's merged) and the other one to the cabal2nix repository (which is basically support for AGPL license). I guess we shouldn't need to make any change to the license part since it will be updated when upstream propagates new release.
