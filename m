From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.haskellPlatform does not ghc-pkg check ?
Date: Sat, 22 Mar 2014 11:42:42 +0000
Message-ID: <1987.c38349311@nixpkgs.nixlore.dev>
In-Reply-To: <1987@nixpkgs.nixlore.dev>
References: <1987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1987#issuecomment-38349311
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just asking for an advice here. I am coming from Arch ... I start wondering if it is such a good idea to use the haskellPlatform at all ... If I need the latest versions of many packages (such as attoparsec and such) I guess I can just use a customized GHC environment and specify all needed haskell libraries in ~/.nixpgks/config.nix ?
