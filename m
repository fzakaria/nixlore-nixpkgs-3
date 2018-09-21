From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDict.fr-any: Link `fr-moderne.dic` to `fr_FR.dic`
Date: Fri, 21 Sep 2018 21:20:31 +0000
Message-ID: <47153.c423673953@nixpkgs.nixlore.dev>
In-Reply-To: <47153@nixpkgs.nixlore.dev>
References: <47153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47153#issuecomment-423673953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47153&attempt_id=b47da1a6-3205-41af-be96-79afbccfd525)

Attempted: hunspellDicts.fr-any, ibus-engines.typing-booster

Partial log (click to expand)
```
  inflating: README.txt
 extracting: es_ES.aff
 extracting: es_ES.dic
installing
'/nix/store/qhdnjnm91mcx6gli4gghjjww1jd1ip9m-hunspell-dict-es-es-rla-2.2/share/myspell/dicts/es_ES.dic' -> '/nix/store/qhdnjnm91mcx6gli4gghjjww1jd1ip9m-hunspell-dict-es-es-rla-2.2/share/hunspell/es_ES.dic'
'/nix/store/qhdnjnm91mcx6gli4gghjjww1jd1ip9m-hunspell-dict-es-es-rla-2.2/share/myspell/dicts/es_ES.aff' -> '/nix/store/qhdnjnm91mcx6gli4gghjjww1jd1ip9m-hunspell-dict-es-es-rla-2.2/share/hunspell/es_ES.aff'
copying path '/nix/store/5j0c94l0yjbq34a5a8y43s7dnidlrl0h-ibus-typing-booster-2.1.1' from 'https://cache.nixos.org'...
building '/nix/store/xj5094wczg7wxfvp3kqynafp7mzcizfw-ibus-typing-booster-2.1.1-with-hunspell.drv'...
/nix/store/l5m6l6yd4hqkyp77krq95ix2sgcc72ba-hunspell-dict-fr-any-dicollecte-5.3
/nix/store/kxy9ynb2h3rccgnlaqs0d4lsspn8myp1-ibus-typing-booster-2.1.1-with-hunspell
```
