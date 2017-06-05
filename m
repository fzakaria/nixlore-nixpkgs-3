From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixup calibre RPATH stuff
Date: Mon, 05 Jun 2017 05:16:30 +0000
Message-ID: <26209.c306105012@nixpkgs.nixlore.dev>
In-Reply-To: <26209@nixpkgs.nixlore.dev>
References: <26209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26209#issuecomment-306105012
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right, I'm sorry :-/  This part of stdenv does seem to need a redesign.  Overriding the default install phase is a rather common setup.  Pushed the patch from @layus for now, until we fix Qt hooks and/or stdenv.
