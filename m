From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Tue, 12 Jan 2016 18:55:51 +0000
Message-ID: <12339.c171014553@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-171014553
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dwarf-fortress-original` is the game as distributed by Tarn Adams (with some `patchelf` on top). `dwarf-fortress` is a wrapper, which takes the game, `dfhack` (if needed) and packs a bunch of shell scripts that create `~/.local/share/df_linux`, set up everything and run DF (from the first derivation).
