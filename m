From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell needs more documentation in the manual
Date: Sun, 31 Mar 2019 22:37:31 +0000
Message-ID: <58624.c478391991@nixpkgs.nixlore.dev>
In-Reply-To: <58624@nixpkgs.nixlore.dev>
References: <58624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58624#issuecomment-478391991
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only thing I see that really could be more helpful is explaining these parameters
```
  inputsFrom ? [],
  buildInputs ? [],
  nativeBuildInputs ? [],
  propagatedBuildInputs ? [],
  propagatedNativeBuildInputs ? [],
```

All of which are the same for `stdenv.mkDerivation` except `inputsFrom` which should have a more detailed description.

And maybe get a link to https://nixos.org/nix/manual/#sec-nix-shell somewhere in there.
