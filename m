From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt 5.12.0 -> 5.12.3 WIP
Date: Thu, 20 Jun 2019 00:53:43 +0000
Message-ID: <60119.c503798571@nixpkgs.nixlore.dev>
In-Reply-To: <60119@nixpkgs.nixlore.dev>
References: <60119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60119#issuecomment-503798571
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.12.4 seems close to 5.12.3, but I'm having trouble "sanely" forward-porting the `qtbase`-related patches-- mostly I'm at the point of essentially rewriting them from scratch (so that I understand the pieces, how they've changed, and how we may want them to work in NixOS-land).  Unfortunately I am not up to this task for the coming weeks (months) most likely, but maybe others find better success with the changes (this is where my hope lies :)).  I don't think it's too hairy, but may require better quickfix-fu or some degree of deep-diving.  It's possible 5.12.4 moves things more towards our preferred situation... that I can't tell is why I'm writing this comment and calling it quits for a bit O:).
