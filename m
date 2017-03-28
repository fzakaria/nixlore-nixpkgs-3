From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Haskell dependency when installing a haskellPackage
Date: Tue, 28 Mar 2017 20:42:34 +0000
Message-ID: <24398.c289898185@nixpkgs.nixlore.dev>
In-Reply-To: <24398@nixpkgs.nixlore.dev>
References: <24398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24398#issuecomment-289898185
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs follows [Stackage LTS 8.x](https://www.stackage.org/lts) to choose the versions we distribute by default. Oftentimes, that is the respective latest version but not always. In case of `binary`, the version used during builds is determined by the GHC version because `binary` is a core library that cannot easily be replaced in user builds.
