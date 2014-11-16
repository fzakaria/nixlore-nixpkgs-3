From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Provide GIT_SSL_CAINFO if missing
Date: Sun, 16 Nov 2014 22:45:24 +0000
Message-ID: <4440.c63243364@nixpkgs.nixlore.dev>
In-Reply-To: <4440@nixpkgs.nixlore.dev>
References: <4440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-63243364
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to see this issue fixed. this wrapper approach should work because
it doesn't touch git-annex. The patch that @edolstra proposes seems like a
better idea but I won't be able to do that before the branch lands.

Since it works on NixOS I suppose it's better to close this and address it
again later.

On Sat, Nov 15, 2014, 12:46 Michael Raskin notifications@github.com wrote:

> @wmertens https://github.com/wmertens do you plan to do anything with
> this PR or are you going to close this?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-63169670.
