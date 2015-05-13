From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 15:09:29 +0000
Message-ID: <7830.c101710326@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830#issuecomment-101710326
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, which would be fixed by catching errors in `release-lib.nix`. Of course, it might also cause some legitimate problems to be hidden.
