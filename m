From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix rtcwake(8) to search $PATH for shutdown(8)
Date: Fri, 02 Jan 2015 11:30:40 +0000
Message-ID: <5523.c68520890@nixpkgs.nixlore.dev>
In-Reply-To: <5523@nixpkgs.nixlore.dev>
References: <5523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5523#issuecomment-68520890
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, here I was thinking it was a service running as root. In that case,
this approach is great 😊

On Fri, Jan 2, 2015, 11:10 Peter Simons notifications@github.com wrote:

> rtcwake calls 'shutdown' as root? How can it do that (unless it has been
> run by root itself)?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5523#issuecomment-68517444.
