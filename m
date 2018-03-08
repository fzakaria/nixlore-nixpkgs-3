From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: properly disable sound by default, if stateVersion > 18.03
Date: Thu, 08 Mar 2018 21:40:05 +0000
Message-ID: <35366.c371633563@nixpkgs.nixlore.dev>
In-Reply-To: <35366@nixpkgs.nixlore.dev>
References: <35366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35366#issuecomment-371633563
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I would, but I agree with @edolstra in that `stateVersion` is not a best variable to bind this to. NixOS needs `configVersion`.
