From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unable to compile/link on darwin
Date: Wed, 03 Sep 2014 04:04:49 +0000
Message-ID: <3592.c54249741@nixpkgs.nixlore.dev>
In-Reply-To: <3592@nixpkgs.nixlore.dev>
References: <3592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3592#issuecomment-54249741
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovek323 Yes, on my machine.  It _seems_ like the patch should make sense on all systems, but I'm still not sure what changed on my system to cause the problem, and thus hesitant to push for this.

Searching (the Internet) for the string `-L/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.9.sdk/usr/lib/system` does turn up a few results, though far fewer than the same but ending at `.../usr/lib`.

Unanswered questions: 1) what changed on my system? (I have no idea) and 2) does this patch make sense to apply everywhere (Irene's answer seems to suggest "yes").
