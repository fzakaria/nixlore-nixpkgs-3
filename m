From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Curl bug makes nix all mental. One-line fix.
Date: Mon, 02 Jul 2012 04:17:43 +0000
Message-ID: <28.c6700235@nixpkgs.nixlore.dev>
In-Reply-To: <28@nixpkgs.nixlore.dev>
References: <28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28#issuecomment-6700235
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, for some reason I assumed curl was part of the stdenv standard $PATH. Makes sense that it wouldn't be. I'll test the patch then merge  if all is well.
