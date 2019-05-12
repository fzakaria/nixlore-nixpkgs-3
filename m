From: "bootchk" <bootchk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimpPlugins.resynthesizer: drop
Date: Sun, 12 May 2019 15:52:47 +0000
Message-ID: <61365.c491607095@nixpkgs.nixlore.dev>
In-Reply-To: <61365@nixpkgs.nixlore.dev>
References: <61365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61365#issuecomment-491607095
X-GitHub-Login: bootchk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the maintainer of resynthesizer, not the original author, but the author of the maintained code.  I am rather sure that nothing was removed.  "fit output to border" : the engine still takes that parameter (called useBorder) but has a few more values, and the GUI of the control panel still lets you specify values, if obliquely.  There WERE some behavior changes in the engine (it no longer inverts the selection on the source image) but that only affected hard core users of the control panel, and has since been thoroughly explained and users can still do all that they ever could do.  Its been so long since 0.16 that I could be mistaken, if you have a test case that fails, I am interested.
