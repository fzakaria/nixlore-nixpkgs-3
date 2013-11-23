From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate replacing makeWrapper shell script with an executable
Date: Sat, 23 Nov 2013 17:57:24 +0000
Message-ID: <1263.c29137566@nixpkgs.nixlore.dev>
In-Reply-To: <1263@nixpkgs.nixlore.dev>
References: <1263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1263#issuecomment-29137566
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should dash instead of bash for wrapper scripts, because dash is known to start much faster than bash does.

I don't like the idea of using a C program, because it's not (easily) possible to see what the wrapper does.
