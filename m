From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go packages capture paths under /tmp
Date: Fri, 15 Apr 2016 17:46:01 +0000
Message-ID: <13995.c210561733@nixpkgs.nixlore.dev>
In-Reply-To: <13995@nixpkgs.nixlore.dev>
References: <13995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13995#issuecomment-210561733
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar That would require setting $TMPDIR to something we scan for, e.g. /tmp/<128-bit random number>. However, forbidding $TMPDIR references would probably break a lot of packages.
