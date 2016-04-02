From: "yokto" <yokto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psi instant messenger crashes at startup
Date: Sat, 02 Apr 2016 20:26:05 +0000
Message-ID: <8764.c204801340@nixpkgs.nixlore.dev>
In-Reply-To: <8764@nixpkgs.nixlore.dev>
References: <8764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8764#issuecomment-204801340
X-GitHub-Login: yokto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest just disabling psimedia. The source from which psimedia is taken is not maintained (last commit 2012). In psi-plus there is still some activity. See https://github.com/psi-plus/psimedia.

I could write a patch if disabling psimedia is an acceptable solution.
