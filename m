From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-1.3.0 version bump
Date: Tue, 03 Dec 2019 13:57:00 +0000
Message-ID: <74338.c561178757@nixpkgs.nixlore.dev>
In-Reply-To: <74338@nixpkgs.nixlore.dev>
References: <74338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74338#issuecomment-561178757
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I vaguely remember that 1.2.0 update couldn't be done in a completely straightforward way… but maybe it was about tests.

Just to expand on this, #67099 mentions that BinaryBuilder.jl causes the build scripts to break so I suspect that getting that to work properly has been more involved than expected.
