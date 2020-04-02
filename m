From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add a callNode2nix similar to callCabal2nix
Date: Thu, 02 Apr 2020 20:16:59 +0000
Message-ID: <62219.c608079597@nixpkgs.nixlore.dev>
In-Reply-To: <62219@nixpkgs.nixlore.dev>
References: <62219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62219#issuecomment-608079597
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know next to nothing about npm but more and more vim packages rely on software from the npm ecosystem (coc, almost every markdown previewer).

I am working on the vim infra and trying to build vim configurations that support the plugin choice. I can make it work for python/lua/haskell but in node, I lack a `node.withPackages()`. Is there any reason not to have such a facility ? @svanderburg
