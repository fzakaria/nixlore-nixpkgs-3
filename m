From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: support phases with buildCommand?
Date: Tue, 02 Jun 2020 06:24:57 +0000
Message-ID: <66826.c637306052@nixpkgs.nixlore.dev>
In-Reply-To: <66826@nixpkgs.nixlore.dev>
References: <66826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66826#issuecomment-637306052
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildCommand` was originally added for functions such as `runCommand`. If you need more than what that offers, just use `stdenv.mkDerivation`. I don't see this change happening so closing.
