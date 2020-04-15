From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.sqlsrv: 5.8.0 -> 5.8.1
Date: Wed, 15 Apr 2020 20:12:23 +0000
Message-ID: <85319.c614256296@nixpkgs.nixlore.dev>
In-Reply-To: <85319@nixpkgs.nixlore.dev>
References: <85319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85319#issuecomment-614256296
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the error message is sadly pretty cryptic, since it originates in `strings-with-deps.nix`. We should try to catch it earlier and say something a bit more informational than `attribute xxx missing`..
