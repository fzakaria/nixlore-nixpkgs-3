From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf: init at 1.132
Date: Wed, 09 Sep 2015 07:35:29 +0000
Message-ID: <9576.c138812877@nixpkgs.nixlore.dev>
In-Reply-To: <9576@nixpkgs.nixlore.dev>
References: <9576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9576#issuecomment-138812877
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, we shouldn't produce `$out/usr/...` but directly `$out/share`, etc. Some tools even rely on this in nix for searching man pages, etc.
