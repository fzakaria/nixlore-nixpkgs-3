From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Explicit version attributes
Date: Mon, 08 Jun 2015 08:21:48 +0000
Message-ID: <8214.c109902775@nixpkgs.nixlore.dev>
In-Reply-To: <8214@nixpkgs.nixlore.dev>
References: <8214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8214#issuecomment-109902775
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that nix-env can't see any attributes from the expression that generated the store path. It just sees that directory in nix store.
