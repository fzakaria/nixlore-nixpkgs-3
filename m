From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt4 build fails during installPhase [Darwin]
Date: Tue, 19 Sep 2017 01:24:57 +0000
Message-ID: <28385.c330400851@nixpkgs.nixlore.dev>
In-Reply-To: <28385@nixpkgs.nixlore.dev>
References: <28385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28385#issuecomment-330400851
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
8d76effc178747f0c8f456fe619c1b014736a6af is the first bad commit
commit 8d76effc178747f0c8f456fe619c1b014736a6af
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Tue Jul 11 16:04:14 2017 -0400

    stdenv-setup: Make the package accumulators associative arrays instead of strings

    This is generally cleaner: less eval, less worrying about separators,
    and probably also faster. I got the idea from that python wrapper
    script.

:040000 040000 eaaa23ebaebbc4c33d6f920b544a2122b37e41fd 0e333474aa6dae7536d1a08b3eeb105fe1a34063 M	pkgs
```
> https://github.com/NixOS/nixpkgs/commit/8d76effc178747f0c8f456fe619c1b014736a6af
