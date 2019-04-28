From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: fix crash with term narrower than completions
Date: Sun, 28 Apr 2019 01:01:11 +0000
Message-ID: <60279.c487331101@nixpkgs.nixlore.dev>
In-Reply-To: <60279@nixpkgs.nixlore.dev>
References: <60279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60279#issuecomment-487331101
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I confirm the bug. can't we wait for the next update of editline instead this the patch was merged and conditions to trigger are quite specific

Oh, hooray I somehow missed it being merged.  :3.  We can wait if that sounds better :+1:.

> (if you open the repl in a wide terminal and narrow it afterwards, the bug is not triggered).

I don't believe this is entirely true-- I think you need to hit enter or something before the new size is respected? Anyway it's not likely something many folks encounter, which I think is the point :).
