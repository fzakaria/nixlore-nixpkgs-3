From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnfc on macOS
Date: Sun, 05 Feb 2017 00:56:27 +0000
Message-ID: <22450.c277489448@nixpkgs.nixlore.dev>
In-Reply-To: <22450@nixpkgs.nixlore.dev>
References: <22450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22450#issuecomment-277489448
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, you have a point. I guess it’s not sandboxing but something similar: building in a pure nix-shell yields non-functional utils.
