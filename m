From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Sat, 10 Oct 2015 03:26:21 +0000
Message-ID: <10026.c147028627@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-147028627
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could just update the package list daily-ish and use the CTAN mirror system; TeXLive holds back most of the updates to core packages, so at least the minimal set will work on old channel versions (and probably more).
One commit per day wouldn't be any more often than Haskell: https://github.com/NixOS/nixpkgs/commits/master?author=peti
