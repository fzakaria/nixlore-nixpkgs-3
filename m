From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.concatStringsSep give different output when bind to a variable.
Date: Thu, 24 Aug 2017 12:46:53 +0000
Message-ID: <28533.c324624747@nixpkgs.nixlore.dev>
In-Reply-To: <28533@nixpkgs.nixlore.dev>
References: <28533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28533#issuecomment-324624747
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test this because it depends on Lua which is broken right now on macOS 😄 also, the bug probably belongs in the Nix tracker, since nothing in nixpkgs should be able to differ in behavior based on how it's bound. It would generally also be helpful to include the version of Nix you're using, since as a Nix bug (assuming this isn't just some obscure corner case), that probably matters.

cc @edolstra
