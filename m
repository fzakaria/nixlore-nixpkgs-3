From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Isabelle/jEdit segmentation fault on start
Date: Thu, 21 Feb 2019 22:08:49 +0000
Message-ID: <56145.c466186953@nixpkgs.nixlore.dev>
In-Reply-To: <56145@nixpkgs.nixlore.dev>
References: <56145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56145#issuecomment-466186953
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the `strace` output pretty much confirms this is the same issue, mixed gdk-pixbuf, 2.36's png loader with 2.38's.
