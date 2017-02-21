From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crack-attack: enable sound support in the crack-attack game.
Date: Tue, 21 Feb 2017 10:28:40 +0000
Message-ID: <22905.c281304261@nixpkgs.nixlore.dev>
In-Reply-To: <22905@nixpkgs.nixlore.dev>
References: <22905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22905#issuecomment-281304261
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I tried building it with `nix-env -f $NIXPKGS --option nix.useSandbox true -iA crack_attack`, and it build fine here (is that command okay? I couldn't find where to enable the `useSandbox` otherwise, /etc/nixos/configuration.nix complains that there is no such option if I add it there). Also, that file (`SDL_types.h`) is provided by the `SDL` package, which is already part of the build inputs for `crack-attack`. Any idea about what's happening here?
