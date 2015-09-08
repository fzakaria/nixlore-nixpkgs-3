From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 16:00:14 +0000
Message-ID: <287.c138610123@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138610123
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unrelated: it looks like my hyphenation hack doesn't work for some combinations of packages. This particular file is in `ancient-hyphengreek`, but that's not the point, as we need to reduce the hyphenation list to only those that are installed.

I'll think again on how to approach this. Can you share what set of texlive packages you use so I can reproduce it?
