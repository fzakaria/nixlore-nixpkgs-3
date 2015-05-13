From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 14:45:18 +0000
Message-ID: <7830.c101694660@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830#issuecomment-101694660
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except tryEval doesn't give us any info about the exception being thrown. And even if we had a way to do that, it would still propagate in the `libfoo` case above, right?
