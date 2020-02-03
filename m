From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.mkShell is executing scripts added to buildInputs
Date: Mon, 03 Feb 2020 02:55:29 +0000
Message-ID: <79061.c581216388@nixpkgs.nixlore.dev>
In-Reply-To: <79061@nixpkgs.nixlore.dev>
References: <79061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79061#issuecomment-581216388
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is an unusual feature in the stdenv, given that this functionality was already provided via setup-hooks in a more explicit way: b23dbb1a5dffbfa3abb47fcd0f1579ac2e6f29fc
