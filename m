From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sat, 28 Mar 2020 22:57:18 +0000
Message-ID: <83111.c605530684@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-605530684
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests would be nice, though it would be a little awkward without NixOS modules

Ah, didn't check whether NixOS modules actually exist. Doing a quick & dirty `systemd.services` definition in the tests until we have modules should suffice I guess, it's more like a "don't forget about tests for the etag patch" for future NixOS module authors.
