From: "hellertime" <hellertime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timerecurrence not building
Date: Sat, 23 Apr 2016 21:21:00 +0000
Message-ID: <11582.c213834273@nixpkgs.nixlore.dev>
In-Reply-To: <11582@nixpkgs.nixlore.dev>
References: <11582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11582#issuecomment-213834273
X-GitHub-Login: hellertime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it appears there was a breaking change in `time` between the version I was targeting and what is now in use. I just release 0.9.3 of `time-recurrence` that should address this, and have it building on GHC 7.10.2 in TravisCI. In addition the code is now building with stack.
