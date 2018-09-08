From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Unquote most URLs
Date: Sat, 08 Sep 2018 18:05:19 +0000
Message-ID: <46378.c419661916@nixpkgs.nixlore.dev>
In-Reply-To: <46378@nixpkgs.nixlore.dev>
References: <46378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46378#issuecomment-419661916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This thread isn't a bad start, IMHO.  RFC is another option.  We could link to that thread from other places if it seems there are too little eyes.

Consistency: note that we have URLs inside `fetchurl` and similar calls very commonly, and there we often want to interpolate some variables, and that can't be done in the unquoted style ATM.
