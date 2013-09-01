From: "danieroux" <danieroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On OSX, `nix-env -Ki guile-2.0.9` fails with "C compiler cannot create executables".
Date: Sun, 01 Sep 2013 19:32:07 +0000
Message-ID: <522.c23631445@nixpkgs.nixlore.dev>
In-Reply-To: <522@nixpkgs.nixlore.dev>
References: <522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522#issuecomment-23631445
X-GitHub-Login: danieroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. Tried nix-1.5.3 today and it got solved.

The result of `nix-env -Ki guile-2.0.9` on OSX/Darwin is now to fetch and install it.
