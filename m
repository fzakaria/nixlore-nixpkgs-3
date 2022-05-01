From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sun, 01 May 2022 07:38:05 +0000
Message-ID: <61575.c1114159373@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-1114159373
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about other use cases, but for TemplateHaskell we seems to be doing fine with just `-fexternal-dynamic-refs`. On the unstable channel `pkgsStatic.haskellPackages` can build pretty complex applications fully statically, so this may not be necessary anymore.
