From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: add example on haskellPackages overlay
Date: Thu, 09 Aug 2018 13:19:34 +0000
Message-ID: <44718.c411754501@nixpkgs.nixlore.dev>
In-Reply-To: <44718@nixpkgs.nixlore.dev>
References: <44718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44718#issuecomment-411754501
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jailbreaking a package means disregarding all versions bounds on the dependencies if you know or hope it will work anyway. I assume you are trying to build ```cabal-helper``` < 0.8.1 and because of the jailbreak ```Cabal``` >= 2.2 is used which doesn't have the ```Distribution.PackageDescription.Parse``` module anymore. I think there is a newer version for ```cabal-helper``` with support for the newest ```Cabal```, so updating would be an option.
