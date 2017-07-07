From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Harden stdenv in two misc ways
Date: Fri, 07 Jul 2017 16:41:09 +0000
Message-ID: <27215.c313732716@nixpkgs.nixlore.dev>
In-Reply-To: <27215@nixpkgs.nixlore.dev>
References: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215#issuecomment-313732716
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, stdenv already requires a newer bash than what macOS provides. (I think it's still stuck at 3.2.) So this seems fine to me.
