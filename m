From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Sun, 13 Dec 2015 10:57:33 +0000
Message-ID: <11557.c164247183@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-164247183
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overhead would be perfectly fine to me, but I'm afraid the legal correctness would be only partially improved.

I'm no lawyer, but it seems debatable whether all contributors jointly hold copyright to _all_ files. There's also no support for #11535 that spurred the discussion in the first place, as Google is not the author but still wants copyright (presumably). I think most FLOSS projects don't do these things properly, so it might still be enough for now...
