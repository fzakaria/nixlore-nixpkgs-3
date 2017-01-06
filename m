From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf: missing manpage
Date: Fri, 06 Jan 2017 08:58:46 +0000
Message-ID: <21706.c270859873@nixpkgs.nixlore.dev>
In-Reply-To: <21706@nixpkgs.nixlore.dev>
References: <21706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21706#issuecomment-270859873
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, will try. Also, isn't there an error in that manual? It says is `$outputMan: is for man pages (except for section 3). They go to man or doc or $outputBin by default.` How can it go into `man` if it already is in `$outputMan`?
