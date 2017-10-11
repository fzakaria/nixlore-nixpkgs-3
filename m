From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2016 -> 2017
Date: Wed, 11 Oct 2017 23:01:33 +0000
Message-ID: <30332.c335972885@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332#issuecomment-335972885
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point we need to create a snapshot and serve it somehow.  (It seems likely that either our texlive infrastructure or tarballs.nixos.org would need a change to work together well.)

Upstream updates continuously, and we don't want that.  http://ctan.math.utah.edu/ctan/tex-archive/systems/texlive/tlnet/archive contains files just two days old.
