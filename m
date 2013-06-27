From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinality breaks some fonts in Firefox
Date: Thu, 27 Jun 2013 11:55:43 +0000
Message-ID: <663.c20113356@nixpkgs.nixlore.dev>
In-Reply-To: <663@nixpkgs.nixlore.dev>
References: <663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/663#issuecomment-20113356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hinting strength is a matter of opinion so users will often want to override it... IMO full hinting looks very much sharper and better for the font I'm using most (DejaVu Serif 9/10).

In my case setting it to slight (local config override) does **not** fix the problem. It seems to me that the right way is rather to override autohint setting for this particular font, which seems to be the cause from the reply on the forum.
