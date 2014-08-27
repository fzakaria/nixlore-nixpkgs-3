From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate why Python readline doesn't work in some cases.
Date: Wed, 27 Aug 2014 13:33:07 +0000
Message-ID: <3786.c53572321@nixpkgs.nixlore.dev>
In-Reply-To: <3786@nixpkgs.nixlore.dev>
References: <3786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3786#issuecomment-53572321
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the wheel-based system one would use python.site instead of buildEnv directly and python.site adds all internal modules (including readline) by default.
