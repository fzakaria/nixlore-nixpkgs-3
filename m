From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeglut/Haskell problem
Date: Sun, 26 Jan 2020 14:31:50 +0000
Message-ID: <32280.c578507186@nixpkgs.nixlore.dev>
In-Reply-To: <32280@nixpkgs.nixlore.dev>
References: <32280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32280#issuecomment-578507186
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a problem with the latest freeglut in that it produces a pkg-config file named glut.pc and no freeglut.pc.
This means any autoconfig approach will not find proper libraries to link.  I brought it up before and the response was that it was not going to be fixed. #76073
