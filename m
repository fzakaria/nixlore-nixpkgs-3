From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: Declarative networkmanager
Date: Mon, 11 Jan 2016 16:26:06 +0000
Message-ID: <12307.c170604145@nixpkgs.nixlore.dev>
In-Reply-To: <12307@nixpkgs.nixlore.dev>
References: <12307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12307#issuecomment-170604145
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra could we merge edolstra/nix@6b70036 (add encrypt primop) into nix? I think this would be a really useful primop.

@heydojo I don't think the gnupg approach would work, since we still need to create a derivation which encrypts the password; hence it's world-readable. So I don't think there's a way to archieve this without adding the mentioned primop (other than implementing it in nix... which is probably far too slow)
