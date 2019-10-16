From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 16 Oct 2019 16:52:39 +0000
Message-ID: <43795.c542793977@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-542793977
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shmish111 Have you already tried [static-haskell-nix](https://github.com/nh2/static-haskell-nix/)? That is based on `pkgsMusl` and contains various other overrides to successfully build static Haskell exes, and what I plan to merge into nixpkgs in the future.

If not, try it out, and if things don't work, file me an issue there :)
