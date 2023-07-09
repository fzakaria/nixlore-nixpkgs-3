From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Sun, 09 Jul 2023 21:50:14 +0000
Message-ID: <81460.c1627834223@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1627834223
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased.

Made the new declarative configuration into the `settings` option and removed `extraConfig`, because merging isn't really feasible.

Updated the remaining knot configs in our tests accordingly.
