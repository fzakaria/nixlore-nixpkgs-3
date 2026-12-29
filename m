From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 23:37:06 +0000
Message-ID: <608718.c8203566559@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#issuecomment-8203566559
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it can't track upstream, probably better to remove it. Debian was on the ball this time but if FreeBSD won't maintain it there is no point for us to.

I added both, we can possibly backport 8a7b1a6c4ffc89975c96dbf743a02d8d6c77af9d and leave ef3c0d97ef8d4992cf79ee1908353414144f04c0 for 27.05

> That being said, any way for us to do an update script for the gssapi patched OpenSSH?

Done in 2749c2a0b4fa78fc71221eaa615acdd13685f8aa
