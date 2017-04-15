From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Sat, 15 Apr 2017 05:44:39 +0000
Message-ID: <24871.c294274104@nixpkgs.nixlore.dev>
In-Reply-To: <24871@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#issuecomment-294274104
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Elitak I mean most of those commits canned squashed as they are themselves broken and fixed by later commits. That makes the overall doff not so bad.

And yeah, I want to first merge my "platform normalization PR", second rebase that non-breaking "ghc-android" branch, and third do the mass rebuild. If you have anything to stage with any of those three, I'm all ears! :)

The first should be very interesting for you because windows target triples are subtle and I do not yet handle that complexity.
