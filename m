From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: Propagate build inputs, add $LDFLAGS
Date: Sun, 06 Oct 2019 21:18:20 +0000
Message-ID: <70466.c538789076@nixpkgs.nixlore.dev>
In-Reply-To: <70466@nixpkgs.nixlore.dev>
References: <70466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70466#issuecomment-538789076
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I did attempt to use a wrapper instead, unfortunately it simply would not work.
I looked through the source and I didn't find any hard references to `/bin`, so I'm not entirely sure what the issue is.
Perhaps https://github.com/vlang/v/issues/1509 is related?
