From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwndbg: fix runtime python deps, fixes #71071
Date: Wed, 16 Oct 2019 11:46:57 +0000
Message-ID: <71219.c542661597@nixpkgs.nixlore.dev>
In-Reply-To: <71219@nixpkgs.nixlore.dev>
References: <71219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71219#issuecomment-542661597
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport:

[detached HEAD 57f68f703a3] pythonPackages.capstone: add missing setuptools dep
 Author: Frederik Rietdijk <fridh@fridh.nl>
 Date: Wed Oct 16 09:59:47 2019 +0200
 1 file changed, 3 insertions(+)
Press Enter to continue
[detached HEAD 0f9b2d9c860] pwndbg: fix runtime python deps, fixes #71071
 Author: Frederik Rietdijk <fridh@fridh.nl>
 Date: Wed Oct 16 09:55:01 2019 +0200
 2 files changed, 22 insertions(+), 32 deletions(-)
