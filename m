From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-gi Haskell package fails to build
Date: Sun, 29 Apr 2018 19:56:24 +0000
Message-ID: <37724.c385277003@nixpkgs.nixlore.dev>
In-Reply-To: <37724@nixpkgs.nixlore.dev>
References: <37724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37724#issuecomment-385277003
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I am working on the master branch with a pin version of pkgs. It works until commit 954e02f835ca42d20f6fd01a940f06edd3fbb0a0 which is the latest to build taffybar-1.0.1.

After that, I will get the exact same error as above. My first try was to use `dontCheck`. Then after a huge amount of compilation it will stop with this error:

http://nixpaste.lbr.uno/Qsk_7cAp?nix

At that point I am a bit lost ...
