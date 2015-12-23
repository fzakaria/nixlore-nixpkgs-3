From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive: xelatex should depend on lmodern fonts
Date: Wed, 23 Dec 2015 07:30:40 +0000
Message-ID: <4324.c166822749@nixpkgs.nixlore.dev>
In-Reply-To: <4324@nixpkgs.nixlore.dev>
References: <4324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4324#issuecomment-166822749
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, do you know what extra TeX Live packages are needed for xelatex? I can add them to our overrides so that `texlive.combine` always includes them. I don't see what better to do right now about it.
