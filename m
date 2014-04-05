From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should cabal.mkDerivation reset modification times?
Date: Sat, 05 Apr 2014 16:10:39 +0000
Message-ID: <1280.c39642552@nixpkgs.nixlore.dev>
In-Reply-To: <1280@nixpkgs.nixlore.dev>
References: <1280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1280#issuecomment-39642552
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think `cabal.mkDerivation` should be resilient to this upstream problem - is there any reason we can't do it, at least on platforms we know can do `tar --touch`?
