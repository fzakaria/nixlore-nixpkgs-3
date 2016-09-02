From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: biber isn't packaged in texlive (-new)
Date: Fri, 02 Sep 2016 15:01:27 +0000
Message-ID: <10926.c244399895@nixpkgs.nixlore.dev>
In-Reply-To: <10926@nixpkgs.nixlore.dev>
References: <10926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10926#issuecomment-244399895
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, then it might be fixed by #16391.

Yes, biber 2.5 corresponds to the biblatex 3.4 in texlive 2016.  We just need to make sure to only upgrade biber when we upgrade texlive.
