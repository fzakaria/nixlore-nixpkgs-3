From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set allowUnfree to false by default
Date: Tue, 08 Apr 2014 22:22:15 +0000
Message-ID: <2134.c39909147@nixpkgs.nixlore.dev>
In-Reply-To: <2134@nixpkgs.nixlore.dev>
References: <2134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2134#issuecomment-39909147
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out to be slightly more complicated than changing the default to `false` (due to the f-prot module causing the unconditional evaluation of the unfree f-prot package, and pkgs_i686 complications), but it's done.
