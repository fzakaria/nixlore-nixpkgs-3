From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract NixOS options documentation generation to a function
Date: Wed, 21 Aug 2019 21:02:23 +0000
Message-ID: <66328.c523647939@nixpkgs.nixlore.dev>
In-Reply-To: <66328@nixpkgs.nixlore.dev>
References: <66328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66328#issuecomment-523647939
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar FWIW I played around a bit more with nmd and now Home Manager uses it to build its documentation: https://github.com/rycee/home-manager/blob/master/doc/default.nix. It's a bit ugly but at least it produces the same output as before.
