From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: setupCompilerEnvironmentPhase doesn't recognize internal libraries
Date: Sun, 14 Jan 2018 10:38:16 +0000
Message-ID: <33149.c357502578@nixpkgs.nixlore.dev>
In-Reply-To: <33149@nixpkgs.nixlore.dev>
References: <33149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33149#issuecomment-357502578
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this in `master` @ 2280127e854a585f19a7db63a6bc8934fc2dd965:

~~~
$ nix-build -A haskellPackages.haddock-api 
/nix/store/hizhrclihvb14mr78famzvipmcdi5rg5-haddock-api-2.18.1
~~~
