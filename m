From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: support phases with buildCommand?
Date: Mon, 26 Aug 2019 15:06:58 +0000
Message-ID: <66826.c524898268@nixpkgs.nixlore.dev>
In-Reply-To: <66826@nixpkgs.nixlore.dev>
References: <66826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66826#issuecomment-524898268
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you want to set `buildPhase` instead?

EDIT: just saw the use case you mentioned, so no I guess.
