From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: 2-alpha -> 1.3.3
Date: Sun, 22 May 2016 15:43:49 +0000
Message-ID: <15622.c220839129@nixpkgs.nixlore.dev>
In-Reply-To: <15622@nixpkgs.nixlore.dev>
References: <15622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15622#issuecomment-220839129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, the diff shown by default isn't really readable due to wrong git heuristics. After reading [upstream description of versions](http://www.fltk.org/articles.php?L825), I think we might even remove `fltk2`; there's no reference in nixpkgs.
