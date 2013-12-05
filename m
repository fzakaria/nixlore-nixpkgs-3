From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add webkitgtk-2.2.3
Date: Thu, 05 Dec 2013 22:11:02 +0000
Message-ID: <1332.c29943791@nixpkgs.nixlore.dev>
In-Reply-To: <1332@nixpkgs.nixlore.dev>
References: <1332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1332#issuecomment-29943791
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would make the 30MB mandatory for many other packages which don't need ICU at all. I think that having two harfbuzz versions is fine. The one with ICU is currently used just by texLive IIRC. (Of course, using mutiple outputs to deal with this would probably be the best solution, although it also has its disadvantages.)
