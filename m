From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trollius 1.0.4 -> 2.1
Date: Fri, 15 Sep 2017 23:33:23 +0000
Message-ID: <29281.c329926646@nixpkgs.nixlore.dev>
In-Reply-To: <29281@nixpkgs.nixlore.dev>
References: <29281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29281#issuecomment-329926646
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried doing a nox review with the patch from this PR applied, and other stuff broke (aiodns was the first package that failed to build). Since this is a band-aid, maybe just fixing the old version would be better in the interim and getting rid of it as soon as packages dependent on trollius are updated. Here's my PR: https://github.com/NixOS/nixpkgs/pull/29444 that fixes the old version.
