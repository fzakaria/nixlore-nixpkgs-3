From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Curl bug makes nix all mental. One-line fix.
Date: Mon, 02 Jul 2012 04:04:51 +0000
Message-ID: <28.c6700139@nixpkgs.nixlore.dev>
In-Reply-To: <28@nixpkgs.nixlore.dev>
References: <28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28#issuecomment-6700139
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What system are you running into this problem on? We can update curl in stdenv-updates (the branch for changes that will cause a rebuild of pretty much every package), but unless you absolutely can't use nix on your system it will be some time until stdenv-updates is merged.

@edolstra: If this can only be worked-around by @gitfoxi by building his own stdenv, would that be enough justification for a quick bugfix stdenv-update?
