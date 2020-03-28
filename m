From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sat, 28 Mar 2020 22:00:35 +0000
Message-ID: <83111.r383351411@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#pullrequestreview-383351411
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for your contribution :-)

While the things I commented are pretty minor, I'm however strongly against merging this without *any* tests whatsoever.

Can you please add a NixOS VM test for these web servers as well?

You could probably generalise our [WebDriver test for nginx](https://github.com/NixOS/nixpkgs/blob/df21a1e977ad200a32f99a3871cfe6917c45a662/nixos/tests/nginx-etag.nix) to work for caddy2 and h2o as well.
