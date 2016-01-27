From: "angus-g" <angus-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Caddy and its NixOS module
Date: Wed, 27 Jan 2016 22:33:08 +0000
Message-ID: <11987.c175895443@nixpkgs.nixlore.dev>
In-Reply-To: <11987@nixpkgs.nixlore.dev>
References: <11987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11987#issuecomment-175895443
X-GitHub-Login: angus-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich I still think the wrapper is pretty hacky, and it would be nice if there was a better way of doing things. It looks like caddy itself will get privilege de-escalation soon (https://github.com/mholt/caddy/issues/528), after which a much simpler package and module could be submitted.
