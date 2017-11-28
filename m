From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Tue, 28 Nov 2017 22:27:24 +0000
Message-ID: <29396.c347685042@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#issuecomment-347685042
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/26805 is needed to fix progated inputs, so there's little point trying cross with this PR alone. I moved the `LDEMULATION` commit to that other PR accordingly. I also pullled  some non-controversial stuff out of the end of this into https://github.com/NixOS/nixpkgs/issues/28448 into https://github.com/NixOS/nixpkgs/issues/28448.

I'm looking to merge this within the week, so I can get onward to the more interesting cross stuff. I now count 3 separate instances of people decently blocked on me unbreaking things, and this has sat open for a while. @edolstra you're the point person for a change this big, so let me know what I can do to help you review.
