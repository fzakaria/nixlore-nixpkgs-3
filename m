From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Fri, 10 Nov 2017 14:03:10 +0000
Message-ID: <31478.r75757897@nixpkgs.nixlore.dev>
In-Reply-To: <31478@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#pullrequestreview-75757897
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds and seems to work, REPL loads up! However, `meta.maintainers` should be probably set.

In regards to `bin/common`, I don't have a strong stance on this one, but it might be better to wrap this derivation so that it's not leaked, as it's done in [Rambox](https://github.com/NixOS/nixpkgs/blob/605453c61bb6ed36ad7605ab6850dc64be031c7b/pkgs/applications/networking/instant-messengers/rambox/default.nix) and [Retroarch](https://github.com/NixOS/nixpkgs/blob/a982b20c3601e5376aa6508b8cadc809b05542b8/pkgs/misc/emulators/retroarch/wrapper.nix).
