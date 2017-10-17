From: "hhomar" <hhomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: enable dvb on Linux
Date: Tue, 17 Oct 2017 18:42:04 +0000
Message-ID: <30449.c337328721@nixpkgs.nixlore.dev>
In-Reply-To: <30449@nixpkgs.nixlore.dev>
References: <30449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30449#issuecomment-337328721
X-GitHub-Login: hhomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is disabled by default starting from 0.26:

https://git.srsfckn.biz/mpv/commit/?id=99cef59fc9a4d33ebbbb4405ec86faf0ff213f0c

I didn't have any problem compiling it against 4.9.56, so I don't know how old the kernel would need to be for it not to compile. Probably older than what is in 17.09.
