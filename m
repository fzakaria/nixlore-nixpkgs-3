From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 15:22:26 +0000
Message-ID: <38727.c381170152@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381170152
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Well, with nuked `$LOCALE_ARCHIVE` it is not that strange.

I dunno, maybe if you create a database with a few fake entries (like NixOS:Nixpkgs or something) then you could both try the same operations in the same environment for the same database…

(I mean that sharing a real database is risky, but a fake database either kills one more difference or gives @mrkkrp two databases that behave differently in the same environment)
