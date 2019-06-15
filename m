From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cataclysm-dda{,-git}: bump version
Date: Sat, 15 Jun 2019 04:12:15 +0000
Message-ID: <60785.c502332813@nixpkgs.nixlore.dev>
In-Reply-To: <60785@nixpkgs.nixlore.dev>
References: <60785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60785#issuecomment-502332813
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. You can package any tileset and use `buildEnv` or `symlinkJoin` to wrap C:DDA binary with `--datadir` argument. Example: https://github.com/mnacamura/nixpkgs-cdda-mods/blob/572e6555dd14abe8bb3bde54234a4a31652c6a44/wrapper.nix#L29
