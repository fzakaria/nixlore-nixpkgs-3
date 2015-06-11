From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove use of builderDefsPackage in font packages.
Date: Thu, 11 Jun 2015 22:57:51 +0000
Message-ID: <8297.c111300057@nixpkgs.nixlore.dev>
In-Reply-To: <8297@nixpkgs.nixlore.dev>
References: <8297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8297#issuecomment-111300057
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c, @relrod:

I think you are behind these packages and I hope you don't mind me converting them to use the more common `stdenv.mkDerivation`. Please have a look at see if they look OK to you. I'm also willing to take over maintainership of these packages if you wish to relinquish them.
