From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: mktextfm: mf command not found
Date: Sat, 25 Mar 2017 22:11:52 +0000
Message-ID: <17717.c289243046@nixpkgs.nixlore.dev>
In-Reply-To: <17717@nixpkgs.nixlore.dev>
References: <17717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17717#issuecomment-289243046
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire: adding `texlive.metafont` into your `texlive.combine` might solve it.
