From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt 5: Fix debug flags
Date: Fri, 19 Jan 2018 23:05:16 +0000
Message-ID: <34047.c359114554@nixpkgs.nixlore.dev>
In-Reply-To: <34047@nixpkgs.nixlore.dev>
References: <34047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34047#issuecomment-359114554
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to reset the commits that we have created to circumvent the bug?

I don't think that's necessary. The only practical difference between `NIX_CFLAGS_COMPILE` and `CXXFLAGS` is that the latter requires extra escapes because it passes through the shell once more.
