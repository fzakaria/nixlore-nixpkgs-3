From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document how to install dictionaries
Date: Sun, 25 Oct 2026 01:27:07 +0000
Message-ID: <71278.c6391939985@nixpkgs.nixlore.dev>
In-Reply-To: <71278@nixpkgs.nixlore.dev>
References: <71278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71278#issuecomment-6391939985
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Thunderbird: [Install extensions manually or using Home Manager.](https://gitlab.com/engmark/root/-/blob/92f2abcaedd7b6a86aa235c4c686a9a4d0f2c931/modules/home-manager/thunderbird.nix#L7-30) Does not detect Aspell or Hunspell dictionaries installed system-wide. 😐

Also supports `DICPATH` like Firefox, see this [comment](https://github.com/NixOS/nixpkgs/issues/71278#issuecomment-6391780319), but it is not part of the wrapper.
