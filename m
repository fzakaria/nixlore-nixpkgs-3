From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Bump beta driver to 361.18
Date: Sat, 05 Mar 2016 01:09:56 +0000
Message-ID: <12719.c192541859@nixpkgs.nixlore.dev>
In-Reply-To: <12719@nixpkgs.nixlore.dev>
References: <12719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12719#issuecomment-192541859
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat -- It's been somewhat more than a day, but I never could figure out what the problem was, save that it's caused by GLVND.

So for now, I've changed the build script to select the legacy driver. I'm running a system with it right now; OpenGL works. Meanwhile the non-beta driver also bumped, so I'm also including that.
