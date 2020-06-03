From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bpython depends on which
Date: Wed, 03 Jun 2020 20:14:27 +0000
Message-ID: <56941.c638437015@nixpkgs.nixlore.dev>
In-Reply-To: <56941@nixpkgs.nixlore.dev>
References: <56941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56941#issuecomment-638437015
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefered not dragging in `xclip` and all its dependencies by default and opened https://github.com/NixOS/nixpkgs/pull/89439. On systems with `xclip` in `$PATH`, this should do the right thing - PTAL.
