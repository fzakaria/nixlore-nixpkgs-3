From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make gtk3 the default gtk
Date: Sat, 08 Aug 2015 13:08:59 +0000
Message-ID: <9164.c128977914@nixpkgs.nixlore.dev>
In-Reply-To: <9164@nixpkgs.nixlore.dev>
References: <9164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9164#issuecomment-128977914
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe most packages shouldn't use the unversioned `gtk` attribute. Maybe for those actually supporting both, but that seems rare and often the expression needs other changes, so it seems better to provide "switching" between the two possibilities by a separate flag anyway.
