From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use "fetchpatch" instead of a patch file.
Date: Mon, 10 Nov 2014 12:16:51 +0000
Message-ID: <4919.c62376489@nixpkgs.nixlore.dev>
In-Reply-To: <4919@nixpkgs.nixlore.dev>
References: <4919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4919#issuecomment-62376489
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that if the patch is more like a semi-fork, it makes sense to use
fetchgit, but if it's more of a "fix something that upstream won't fix for
a while/ever" I vastly prefer a local copy.

On Mon Nov 10 2014 at 12:44:28 PM lethalman notifications@github.com
wrote:

> @vcunat https://github.com/vcunat what's hard with a curl into nixpkgs
> tree of the patch? Don't know. This is not a big patch.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4919#issuecomment-62373536.
