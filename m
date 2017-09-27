From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip fails on darwin with "mv: Argument list too long"
Date: Wed, 27 Sep 2017 22:05:17 +0000
Message-ID: <27448.c332669250@nixpkgs.nixlore.dev>
In-Reply-To: <27448@nixpkgs.nixlore.dev>
References: <27448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27448#issuecomment-332669250
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seams like this issue breaks anything that uses `callCabal2nix`.   Is there a work around for this?  I'm using a NixOS VM for now, but I would much prefer to be able to use macOS.

Could we use `zip -d` to delete one of the offending files from the zip file before we unpack it?
