From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between texlive and asymptote
Date: Sat, 23 Sep 2017 16:31:37 +0000
Message-ID: <29671.c331648278@nixpkgs.nixlore.dev>
In-Reply-To: <29671@nixpkgs.nixlore.dev>
References: <29671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29671#issuecomment-331648278
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you list are feasible options. I just don't think they provide any
benefit.

When I look at the TeX code provided by `texlive.asymptote`, I think
it will be a lot of «fun» if a fresh release of asymptote binary gets 
incompatible with any of that. Because that would break all the 
standalone handwritten asymptote code, too.

Anyway, I ran the diff on the file in question, and the difference is
restricted to copyright years and package versioning information.

Just for fun, CTAN seems to contain a version of asymptote package that
actually carries Windows 32-bit binaries.

(I am currently trying to actually test the fix — the most expensive
part is upgrading my mid-sized TeXLive installation to `scheme-full`)
