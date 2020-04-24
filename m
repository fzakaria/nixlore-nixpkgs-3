From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Fri, 24 Apr 2020 22:05:36 +0000
Message-ID: <85922.c619258328@nixpkgs.nixlore.dev>
In-Reply-To: <85922@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619258328
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[That's no good](https://github.com/bqv/nixos/blob/b13457c1a4f1a6b76ac18a8d569c3f7261f9aa61/overlays/nheko.nix#L5) - I'm pretty sure that your final derivation references both `boost.dev` and `.out` - Not good for closure size.
