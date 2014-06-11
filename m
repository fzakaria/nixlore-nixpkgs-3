From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Wed, 11 Jun 2014 04:59:03 +0000
Message-ID: <2798.c45701933@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-45701933
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: nice... only about half of the aborted jobs got re-aborted :-/

In the next evaluation I see a failed Haskell test, but that might be out-of-disk again, as there are almost 7k abortions (the same build machine, again).

OK, with this abortion rate, I'm resigning on better separation of fixes. Added a few "safe" updates.
