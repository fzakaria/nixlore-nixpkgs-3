From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use "fetchpatch" instead of a patch file.
Date: Mon, 10 Nov 2014 11:40:56 +0000
Message-ID: <4919.c62373203@nixpkgs.nixlore.dev>
In-Reply-To: <4919@nixpkgs.nixlore.dev>
References: <4919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4919#issuecomment-62373203
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it depends on the particular case (and personal taste). Fetching is easier to update to newer patch versions (the poppler case, for example), and big patches IMO make nixpkgs tree and diffs messy (not this case at all).
