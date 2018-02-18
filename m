From: "Zitrax" <Zitrax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages stdenv broken on master and unstable, can't find C++ headers?
Date: Sun, 18 Feb 2018 00:29:02 +0000
Message-ID: <28223.c366482410@nixpkgs.nixlore.dev>
In-Reply-To: <28223@nixpkgs.nixlore.dev>
References: <28223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28223#issuecomment-366482410
X-GitHub-Login: Zitrax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this supposed to work now? At least I am having the same problem on unstable(18.03); g++ works but clang fails and does not find the headers. I might have missed something though, rather new to nix.
