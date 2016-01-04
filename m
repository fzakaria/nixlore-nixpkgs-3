From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Vulnerability Scanner
Date: Mon, 04 Jan 2016 22:40:55 +0000
Message-ID: <12035.c168834891@nixpkgs.nixlore.dev>
In-Reply-To: <12035@nixpkgs.nixlore.dev>
References: <12035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12035#issuecomment-168834891
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's almost always one of these two cases:
- some people still care for it and thus some security patch(es) soon appear somewhere, e.g. in a large distro, or
- basically noone uses it and thus we can remove it from nixpkgs (or at least mark with `meta.broken` for the time being).
