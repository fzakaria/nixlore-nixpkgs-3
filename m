From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pycrypto: deprecate in favor of pycryptodome
Date: Thu, 23 Feb 2017 10:12:14 +0000
Message-ID: <21671.c281951215@nixpkgs.nixlore.dev>
In-Reply-To: <21671@nixpkgs.nixlore.dev>
References: <21671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21671#issuecomment-281951215
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One solution is to add a `pycrypto-original` which packages can choose to use, This package would be marked as broken or insecure https://github.com/NixOS/nixpkgs/pull/22890. That means your users have to explicitly allow using `pycrypto-original` in order to use your package.
