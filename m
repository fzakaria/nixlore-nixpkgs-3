From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHC 8.6 fixes and bound relaxation
Date: Mon, 14 Jan 2019 00:55:34 +0000
Message-ID: <53680.c453881712@nixpkgs.nixlore.dev>
In-Reply-To: <53680@nixpkgs.nixlore.dev>
References: <53680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53680#issuecomment-453881712
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've re-pushed with fixed line endings in the patch files. Can you please ask ofborg to rebuild?

(GHC 8.4.4 will fail because the fix that adds `contravariant` to `aeson`'s deps hasn't landed yet. See #53748)
