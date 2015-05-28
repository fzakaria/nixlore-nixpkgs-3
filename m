From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Set HOME enviroment variable to current build directory in build phases
Date: Thu, 28 May 2015 13:26:39 +0000
Message-ID: <8037.c106308306@nixpkgs.nixlore.dev>
In-Reply-To: <8037@nixpkgs.nixlore.dev>
References: <8037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8037#issuecomment-106308306
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `HOME` would be a problem for `nix-shell` BTW. Of course, it can be made conditional.
