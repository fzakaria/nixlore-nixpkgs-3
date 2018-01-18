From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Cabal Flags Being Ignored?
Date: Thu, 18 Jan 2018 07:10:53 +0000
Message-ID: <33926.c358557834@nixpkgs.nixlore.dev>
In-Reply-To: <33926@nixpkgs.nixlore.dev>
References: <33926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33926#issuecomment-358557834
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5:34 PM plus shouldn't it be buildInputs?
no because the haskellPackages.mkDerivation is changing all of the things compared to the stdenv.mkDerivation, while keeping the same name
