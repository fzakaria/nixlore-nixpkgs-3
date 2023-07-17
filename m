From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 17 Jul 2023 10:32:05 +0000
Message-ID: <81460.c1637833418@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1637833418
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK the only unresolved question is whether still allow something like extraConfig, even if just for the option of using upstream-style file instead of .settings?

Adding a `settingsFile` option sounds like a good escape hatch to me. How would you bring `extraConfig` into the existing order?
