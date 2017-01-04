From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin reproducible builds
Date: Wed, 04 Jan 2017 23:19:30 +0000
Message-ID: <21629.c270516214@nixpkgs.nixlore.dev>
In-Reply-To: <21629@nixpkgs.nixlore.dev>
References: <21629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21629#issuecomment-270516214
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I noticed before that a lot of stuff on darwin didn't seem to be reproducible, didn't realise that it was because of the stdenv.

I guess I'm not 100% because I don't know what's causing the Mach-O executable to not be reproducible. It's possible that something else is at work. But "hello" is completely reproducible on Linux without a problem.
