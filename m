From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Sat, 11 May 2019 13:43:36 +0000
Message-ID: <60664.c491512244@nixpkgs.nixlore.dev>
In-Reply-To: <60664@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#issuecomment-491512244
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just tried to throw together a minimal build from source and the first thing I ran into was some problem about missing Jython. This is going to be fun... (Maybe I did something wrong with the Gradle init config thing...). Maybe it's easier to build the full package... I know basically nothing about Gradle and only want to learn just enough to get this to work.

@artemist I don't suppose you've tried any source builds?
