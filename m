From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt: build with -pipe for some amount of parallelism
Date: Thu, 09 Apr 2015 16:55:46 +0000
Message-ID: <7277.c91289957@nixpkgs.nixlore.dev>
In-Reply-To: <7277@nixpkgs.nixlore.dev>
References: <7277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7277#issuecomment-91289957
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might put it in defaults, I think. Memory is the only disadvantage I've found. I've done no testing, but I only expect the compilation and linking stages to have larger memory consumption, so it shouldn't be so bad, as linking is typically a separate command anyway.

EDIT: I clarified what I wrote &ndash; I didn't think it might already be in defaults; I thought we might put it in there.
