From: "djgoku" <djgoku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 20.0 -> 20.1
Date: Wed, 08 Nov 2017 05:39:34 +0000
Message-ID: <31380.c342716251@nixpkgs.nixlore.dev>
In-Reply-To: <31380@nixpkgs.nixlore.dev>
References: <31380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31380#issuecomment-342716251
X-GitHub-Login: djgoku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh ok, I think there are a few documentation updates that I could update for this: nixpkgs/doc/languages-frameworks/beam.xml - https://nixos.org/nixpkgs/manual/#how-to-install-beam-packages

`nix-env -f "<nixpkgs>" -qaP -A beamPackages` doesn't work for me this works though: `nix-env -f "<nixpkgs>" -qaP -A beam.interpreters`

Should I try to update these too?
