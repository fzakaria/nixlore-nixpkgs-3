From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: cross-compilation adds native bash to the closure
Date: Thu, 27 Feb 2020 01:09:32 +0000
Message-ID: <81153.c591725051@nixpkgs.nixlore.dev>
In-Reply-To: <81153@nixpkgs.nixlore.dev>
References: <81153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81153#issuecomment-591725051
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I don't know if an issue there would help as it's already been fixed in HEAD. It seems to have been fixed by the partial rust rewrite, though, so I'm not sure how easily the fix backports to the current (2.3) nix releases. Thus my suggestion of the temporary hack until cross-compiling works for what is currently the unstable version of nix (i.e. nixUnstable in nixpkgs)
