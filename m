From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposed plan to package the dotNET ecosystem in Nix [Discussion]
Date: Fri, 22 May 2015 13:22:51 +0000
Message-ID: <7938.c104659470@nixpkgs.nixlore.dev>
In-Reply-To: <7938@nixpkgs.nixlore.dev>
References: <7938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7938#issuecomment-104659470
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know nothing about nuget or how mono libraries are usually packaged. Anyway it's ok if the nuget zip + copy is the easiest way at the beginning. Indeed using paket would be interesting for autogenerating dependencies somehow by imitating a kind of local mirror.

I would be ok to review any implementation, as long as it's viable for our nixpkgs. What does it mean:
- it works in most cases
- maximizes sharing
- it's easy to package applications and libraries
- it must work with nix-shell
- it shouldn't make any assumption about the user environment.

Also make sure to check the actual nixpkgs code for C# libs like gtksharp ecc..
