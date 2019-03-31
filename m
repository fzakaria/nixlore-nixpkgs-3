From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a texlive collection with everything needed by sphinx
Date: Sun, 31 Mar 2019 12:49:05 +0000
Message-ID: <58571.c478338810@nixpkgs.nixlore.dev>
In-Reply-To: <58571@nixpkgs.nixlore.dev>
References: <58571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58571#issuecomment-478338810
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the default sphinx will better be without TeX.  `sphinx.foo` added by `passthru` might be a nice way to expose the most commonly useful list of TeX packages.  At a quick look, [1] and [2] aren't very helpful, because Debian/Ubuntu split the whole TeX Live _only_ in a few big packages.

_The advantage of `passthru` is that it wouldn't affect `sphinx` itself in any way except for adding the attribute(s)._
