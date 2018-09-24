From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.3.1 -> 0.33.5
Date: Mon, 24 Sep 2018 23:59:08 +0000
Message-ID: <47273.c424163491@nixpkgs.nixlore.dev>
In-Reply-To: <47273@nixpkgs.nixlore.dev>
References: <47273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47273#issuecomment-424163491
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version appears to have no potential backwards-compatibility-breaking changes pointed in the changelog (apart from changes in the log format, which, I think, can be disregarded, and the removal of the `nuke-room-from-db.sh` script, which doesn't affect us anyway as it doesn't appear to make its way up to the nix package).

As a consequence, I am in favor of backporting to 18.09.
