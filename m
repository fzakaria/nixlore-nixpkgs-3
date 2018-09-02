From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: nixos-help knows about colon-separated BROWSER
Date: Sun, 02 Sep 2018 18:31:27 +0000
Message-ID: <45911.c417949963@nixpkgs.nixlore.dev>
In-Reply-To: <45911@nixpkgs.nixlore.dev>
References: <45911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45911#issuecomment-417949963
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*post-merge comment*

While it seems wateful to run `xdg-open` if it's using the same semantics for `$BROWSER`, `xdg-open` does more than simply looking at `$BROWSER`.
