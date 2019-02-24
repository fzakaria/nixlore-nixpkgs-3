From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix darwin bootstrapping
Date: Sun, 24 Feb 2019 10:49:07 +0000
Message-ID: <56291.c466762745@nixpkgs.nixlore.dev>
In-Reply-To: <56291@nixpkgs.nixlore.dev>
References: <56291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56291#issuecomment-466762745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick idea: what about applying darwin-only patches only on darwin?  That way we won't need to rebuild elsewhere when touching them (in future).
