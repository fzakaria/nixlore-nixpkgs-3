From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Fri, 02 May 2014 11:33:12 +0000
Message-ID: <2447.c42020281@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-42020281
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If glibc is changed more often than tzdata, I don't see any objection to this. With the stable branches and the way channel propagation works, I can't see any objection to minor point glibc updates on stable and major updates on master when they happen, and we can just lump in the latest tzdata change at that time. +1 for hard-coding.
