From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to Hydra module
Date: Wed, 03 Aug 2016 07:26:27 +0000
Message-ID: <17469.c237163178@nixpkgs.nixlore.dev>
In-Reply-To: <17469@nixpkgs.nixlore.dev>
References: <17469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17469#issuecomment-237163178
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging into this some more, I found that https://github.com/NixOS/hydra/commit/74dfcc84e9c2a40765c78ebd82650af55e027501 introduced this. This breaks the old behaviour which was to just use `/etc/nix/machines`. I think this should also be fixed (add the default value) in upstream hydra.
