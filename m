From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: Don't use envHooks anymore
Date: Sat, 06 Jan 2018 15:27:46 +0000
Message-ID: <33524.c355753996@nixpkgs.nixlore.dev>
In-Reply-To: <33524@nixpkgs.nixlore.dev>
References: <33524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33524#issuecomment-355753996
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably. There's three left:
```
data/misc/tzdata/tzdata-setup-hook.sh
applications/misc/gnuradio/default.nix
development/libraries/dleyna-core/setup-hook.sh
```

This one is the only one holding back the channel though, as far as I can see.
