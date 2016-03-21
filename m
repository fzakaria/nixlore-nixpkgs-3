From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to use lib.optional keys with configuration.nix
Date: Mon, 21 Mar 2016 03:16:37 +0000
Message-ID: <14097.c199094976@nixpkgs.nixlore.dev>
In-Reply-To: <14097@nixpkgs.nixlore.dev>
References: <14097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14097#issuecomment-199094976
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Thanks! Should this be considered a bug in the postfix pkg?

How do those flags play with hydra? I assume if hydra would build all that would result in a complexity explosion. On the other hand, what does a successful hydra build mean if one can break it using some of the options the packages provide? The test coverage of the packages would only partial?
