From: "JonathanILevi" <JonathanILevi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD (DRuntime & Phobos) as lib
Date: Wed, 08 Jan 2020 04:45:10 +0000
Message-ID: <72604.c571889174@nixpkgs.nixlore.dev>
In-Reply-To: <72604@nixpkgs.nixlore.dev>
References: <72604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72604#issuecomment-571889174
X-GitHub-Login: JonathanILevi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I will see if I can make a more minimal example.

Your shell.nix seems to be using dmd but my problem is linking to the runtime and Phobos libs with with a different linker.  

More similar to what I am trying to do is use a D library in a C application (but still with Phobos and the runtime).  The C linker needs to link the Druntime and Phobos along with the D library's libs.

I will see if I can make an example reproducing the problem with C rather than Haskell.
