From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revamp Agda builder, add documentation
Date: Wed, 25 Apr 2018 07:37:26 +0000
Message-ID: <39318.c384189491@nixpkgs.nixlore.dev>
In-Reply-To: <39318@nixpkgs.nixlore.dev>
References: <39318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39318#issuecomment-384189491
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu Can you describe the use-case in a little more detail? It seems to me like the user could use `agda.withPackages`, since `emacs` will find the wrapped `agda` binary.
