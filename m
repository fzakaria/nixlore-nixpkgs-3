From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Mon, 20 Jul 2020 23:02:42 +0000
Message-ID: <19741.c661415189@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-661415189
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I published https://fzakaria.com/2020/07/20/packaging-a-maven-application-with-nix.html to help anyone who wants understand _one way_ with which to package a Maven application.

I also started yet another solution to create a Nix attrset with the Maven dependencies at https://github.com/fzakaria/mvn2nix
I think it differs from mvn2nix plugin because it's not a plugin but a separate binary + can be built itself with Nix.

It's also a much smaller codebase to audit & reason through.
