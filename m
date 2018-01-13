From: "rihardsk" <rihardsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: setupCompilerEnvironmentPhase doesn't recognize internal libraries
Date: Sat, 13 Jan 2018 12:39:07 +0000
Message-ID: <33149.c357432273@nixpkgs.nixlore.dev>
In-Reply-To: <33149@nixpkgs.nixlore.dev>
References: <33149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33149#issuecomment-357432273
X-GitHub-Login: rihardsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#33333 doesn't solve the original issue on Arch Linux. I still get the same error output as in the original post, when I run `nix-build -A haskellPackages.haddock-api` on `master` at c11b87b5733. @peti I think this should be reopened.
