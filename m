From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf setup hook writes to $out
Date: Thu, 03 Apr 2014 13:56:06 +0000
Message-ID: <2115.c39453544@nixpkgs.nixlore.dev>
In-Reply-To: <2115@nixpkgs.nixlore.dev>
References: <2115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2115#issuecomment-39453544
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also consider having nix-shell set `$out` to `/tmp/<something>`.
