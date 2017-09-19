From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Tue, 19 Sep 2017 01:22:02 +0000
Message-ID: <29254.c330400425@nixpkgs.nixlore.dev>
In-Reply-To: <29254@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#issuecomment-330400425
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work!

Does this work on Sierra? On my system I get (say running ```valgrind ls```):
```
valgrind: mmap-FIXED(0x0, 253952) failed in UME (load_segment1) with error 12 (Cannot allocate memory).
```
I'm running 10.12.6 with no CLT or XCode. I've also tried building valgrind from current master (b9df4c8dec4d) instead of version 3.13.0. That didn't help.
