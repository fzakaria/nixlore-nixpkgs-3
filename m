From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: WICD
Date: Mon, 05 Sep 2016 09:00:14 +0000
Message-ID: <13345.c244695375@nixpkgs.nixlore.dev>
In-Reply-To: <13345@nixpkgs.nixlore.dev>
References: <13345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13345#issuecomment-244695375
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- only move "Enable wicd, disable other networking" to `networking.wicd.enable` option
- find somebody that uses `wicd` that can verify that documentation is actually correct

i don't see a value to actually document how to debug wireless adapters.

@siddhanathan does it makes sense?
