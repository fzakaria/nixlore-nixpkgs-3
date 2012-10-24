From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libdrm and mesa to fix https://github.com/NixOS/nixpkgs/issues/163
Date: Wed, 24 Oct 2012 09:49:43 +0000
Message-ID: <171.c9733782@nixpkgs.nixlore.dev>
In-Reply-To: <171@nixpkgs.nixlore.dev>
References: <171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171#issuecomment-9733782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, just FYI, @edolstra is definitely against mesa-9\* in trunk now [1]. And I must agree that generally, things not seen as "stable" by upstream don't belong to trunk, because they can cause many other issues.

This is quite a serious problem, though...

[1] http://lists.science.uu.nl/pipermail/nix-dev/2012-October/009941.html
