From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg build fails on mac os x
Date: Fri, 07 Jun 2019 17:20:14 +0000
Message-ID: <60313.c499968280@nixpkgs.nixlore.dev>
In-Reply-To: <60313@nixpkgs.nixlore.dev>
References: <60313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60313#issuecomment-499968280
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could add a patch to disable these tests on darwin: https://github.com/gpg/gpgme/blob/f9c923bb2d87711235312e8085964372d7480ce4/tests/gpg/Makefile.am#L35
