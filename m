From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openssl in coreutils makes *sum programs much faster (RFC)
Date: Mon, 30 Jul 2018 11:06:41 +0000
Message-ID: <43983.c408827506@nixpkgs.nixlore.dev>
In-Reply-To: <43983@nixpkgs.nixlore.dev>
References: <43983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43983#issuecomment-408827506
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coreutils is part of stdenv. To build stdenv there is a pre-build bootstrap tarball. To use openssl in stdenv it also needs to be part of the boostraping, I think.
