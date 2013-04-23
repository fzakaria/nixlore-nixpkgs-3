From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slim: Blank screen after logging in and out twice
Date: Tue, 23 Apr 2013 07:38:15 +0000
Message-ID: <483.c16843697@nixpkgs.nixlore.dev>
In-Reply-To: <483@nixpkgs.nixlore.dev>
References: <483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483#issuecomment-16843697
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried it twice.  The first time*, I saw the blank screen behaviour, and in top, slim was using 100% cpu, and ignoring TERM signals.  The second time, I saw the text console behaviour, and top didn't show anything using CPU.

I'm off to bed; will check back later.

*This was with a modified gnutls expression, but that should be irrelevant.
