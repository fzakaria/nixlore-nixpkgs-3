From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build texlive.luatex on latest unstable
Date: Thu, 06 Oct 2016 15:39:45 +0000
Message-ID: <19301.c252001532@nixpkgs.nixlore.dev>
In-Reply-To: <19301@nixpkgs.nixlore.dev>
References: <19301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19301#issuecomment-252001532
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You use it wrong. No `texlive.pname` is meant to be separately usable (and it's not even meant to be a package).
